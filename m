From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libks: 2.0.11 -> 2.1.0
Date: Wed, 11 Nov 2026 13:33:59 +0000
Message-ID: <586722.patch.bb53e1de66c2@nixpkgs.nixlore.dev>
In-Reply-To: <586722@nixpkgs.nixlore.dev>
References: <586722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586722/commits/bb53e1de66c2a60408b821b55d856a57109b7ba7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libks/package.nix b/pkgs/by-name/li/libks/package.nix
index 596135ce7112..a7c89778d4b9 100644
--- a/pkgs/by-name/li/libks/package.nix
+++ b/pkgs/by-name/li/libks/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libks";
-  version = "2.0.11";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "signalwire";
     repo = "libks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tPhGXDEAKgeODAcM6hu4GDU83A3Zi7sIMnTQkfCGlFc=";
+    hash = "sha256-56CmNhA7TpVLv/JlfrMhuPPFFNV6LRcjSYrQjRZtLnA=";
   };
 
   patches = [
