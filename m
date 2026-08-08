From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libzdb: 3.5.0 -> 3.6.0
Date: Sat, 08 Aug 2026 08:05:38 +0000
Message-ID: <550419.patch.3fb674434782@nixpkgs.nixlore.dev>
In-Reply-To: <550419@nixpkgs.nixlore.dev>
References: <550419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550419/commits/3fb674434782023f0f379198be27a2431994a3e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libzdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libzdb/package.nix b/pkgs/by-name/li/libzdb/package.nix
index 3ccb1f6d9388..55388d71388a 100644
--- a/pkgs/by-name/li/libzdb/package.nix
+++ b/pkgs/by-name/li/libzdb/package.nix
@@ -11,14 +11,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.5.0";
+  version = "3.6.0";
   pname = "libzdb";
 
   src = fetchFromBitbucket {
     owner = "tildeslash";
     repo = "libzdb";
     tag = "release-${lib.replaceString "." "-" finalAttrs.version}";
-    hash = "sha256-fZSTu/BGIFsbEHSB/+2SObb9myg+Iyc1IDxnpv/EEhU=";
+    hash = "sha256-D9JHIpIEA1Y8y5ZinQzs32rjnKkdknM9I1OofCD0zK0=";
   };
 
   nativeBuildInputs = [
