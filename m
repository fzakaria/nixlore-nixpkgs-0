From: "Isa" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etherpad-lite: 3.3.17 -> 3.3.19
Date: Tue, 17 Nov 2026 16:53:49 +0000
Message-ID: <589579.patch.63abd28e5f90@nixpkgs.nixlore.dev>
In-Reply-To: <589579@nixpkgs.nixlore.dev>
References: <589579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589579/commits/63abd28e5f90978e2fa7f90a2798662615c7be48
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etherpad-lite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/et/etherpad-lite/package.nix b/pkgs/by-name/et/etherpad-lite/package.nix
index 547b45543acd..2c00f2652b16 100644
--- a/pkgs/by-name/et/etherpad-lite/package.nix
+++ b/pkgs/by-name/et/etherpad-lite/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "etherpad-lite";
-  version = "3.3.17";
+  version = "3.3.19";
 
   src = fetchFromGitHub {
     owner = "ether";
     repo = "etherpad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/idVzI/xjf8b3eoZURYDHRbgDEH/dAbmjLF+0lSK4+s=";
+    hash = "sha256-6esxmveU6Dw0z11L9y09ja3Mg5syZJYwrtU0kyWwe2o=";
   };
 
   patches = [
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_12;
     fetcherVersion = 4;
-    hash = "sha256-41iZ/oYVPx8BH+Qx0IJotektW2uwd7osDR71QTLbjpQ=";
+    hash = "sha256-x9zPZh0Aa/RQDq/fmmzIfQ9sbMR9Gc8YeazwunMp9GU=";
   };
 
   nativeBuildInputs = [
