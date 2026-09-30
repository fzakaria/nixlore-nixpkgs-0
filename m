From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] splash: 4.0.0 -> 4.0.1
Date: Wed, 30 Sep 2026 13:09:37 +0000
Message-ID: <568660.patch.b8e58355522a@nixpkgs.nixlore.dev>
In-Reply-To: <568660@nixpkgs.nixlore.dev>
References: <568660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568660/commits/b8e58355522a433bc7c00b4aaadac4a449fe6deb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/splash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/splash/package.nix b/pkgs/by-name/sp/splash/package.nix
index 2c419c43ce21..13687bb9624d 100644
--- a/pkgs/by-name/sp/splash/package.nix
+++ b/pkgs/by-name/sp/splash/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "splash";
-  version = "4.0.0";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "danieljprice";
     repo = "splash";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-HiKQCnpq4TBlxIQ4T46YuI4S/PH6KF79jmSyAKh4g/o=";
+    hash = "sha256-DdMsFRDiNYSoF54sRn9/WJoEpUws25Wl37cWFEZiH6A=";
   };
 
   nativeBuildInputs = [
