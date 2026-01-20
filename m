From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pure-ftpd: 1.0.52 -> 1.0.53
Date: Tue, 20 Jan 2026 00:30:25 +0000
Message-ID: <481812.patch.c5e8c25a060c@nixpkgs.nixlore.dev>
In-Reply-To: <481812@nixpkgs.nixlore.dev>
References: <481812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481812/commits/c5e8c25a060c9901e2ebb00ce07c75d14549f09c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pure-ftpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/pure-ftpd/package.nix b/pkgs/by-name/pu/pure-ftpd/package.nix
index 46aadf993e3b..fab0c8d2cab7 100644
--- a/pkgs/by-name/pu/pure-ftpd/package.nix
+++ b/pkgs/by-name/pu/pure-ftpd/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pure-ftpd";
-  version = "1.0.52";
+  version = "1.0.53";
 
   src = fetchurl {
     url = "https://download.pureftpd.org/pub/pure-ftpd/releases/pure-ftpd-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-ESbzqVhW0IiJ/4lwPLGqnsmSTZOdFU6WkEySDwXcPHQ=";
+    hash = "sha256-s/KwGUIjseiL+LDfnpH/tdG5gSNW6d1GXy+XtyshJl8=";
   };
 
   buildInputs = [
