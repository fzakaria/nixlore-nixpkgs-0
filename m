From: "Isa" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etherpad-lite: 3.3.19 -> 3.3.20
Date: Fri, 20 Nov 2026 14:33:41 +0000
Message-ID: <590882.patch.4c9af68f768c@nixpkgs.nixlore.dev>
In-Reply-To: <590882@nixpkgs.nixlore.dev>
References: <590882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590882/commits/4c9af68f768c03e864dc52b6b4559e5179829111
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etherpad-lite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/et/etherpad-lite/package.nix b/pkgs/by-name/et/etherpad-lite/package.nix
index 36bbf17d0be2..630fb226c451 100644
--- a/pkgs/by-name/et/etherpad-lite/package.nix
+++ b/pkgs/by-name/et/etherpad-lite/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "etherpad-lite";
-  version = "3.3.19";
+  version = "3.3.20";
 
   src = fetchFromGitHub {
     owner = "ether";
     repo = "etherpad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6esxmveU6Dw0z11L9y09ja3Mg5syZJYwrtU0kyWwe2o=";
+    hash = "sha256-u76b3aD//TjHRrtPHxGDwBdavsnrupIE1LDPwx8By9s=";
   };
 
   patches = [
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-KL91GyFTn2pDwiQcDOHLrdNi9XKF91+NiNCCvoqloN8=";
+    hash = "sha256-wCI1/RYjU7e8aklysnGqrDnkBWWwcLXP9XhmhXsB9ik=";
   };
 
   nativeBuildInputs = [
