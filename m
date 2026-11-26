From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcbor: 0.14.1 -> 0.15.1
Date: Thu, 26 Nov 2026 13:32:14 +0000
Message-ID: <593630.patch.00be31f8511c@nixpkgs.nixlore.dev>
In-Reply-To: <593630@nixpkgs.nixlore.dev>
References: <593630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593630/commits/00be31f8511cacd856d32c8ad1f6c76c59378467
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcbor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcbor/package.nix b/pkgs/by-name/li/libcbor/package.nix
index 0cb6241db406..2baf1a86ea02 100644
--- a/pkgs/by-name/li/libcbor/package.nix
+++ b/pkgs/by-name/li/libcbor/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcbor";
-  version = "0.14.1";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "PJK";
     repo = "libcbor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oGhmuKLqkdtnVFDKTUUEX0futgDHIudSQMTUXirWShY=";
+    hash = "sha256-PC5PRysvhDXkFJgtBt/jGvg3hmqpFXVS+KeiyQ4bq9c=";
   };
 
   outputs = [
