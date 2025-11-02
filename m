From: "da157" <da157@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: rename awwpotato to da157
Date: Sun, 02 Nov 2025 05:13:26 +0000
Message-ID: <457713.patch.3b5520528ac5@nixpkgs.nixlore.dev>
In-Reply-To: <457713@nixpkgs.nixlore.dev>
References: <457713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457713/commits/3b5520528ac597a2c0f903aa0acb2e7b8462ce0c
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can be verified by visiting https://api.github.com/users/0xda157 and
https://awwpotato.xyz
---
 maintainers/maintainer-list.nix               | 14 +++++++-------
 pkgs/by-name/az/az-pim-cli/package.nix        |  2 +-
 pkgs/by-name/ca/calligraphy/package.nix       |  2 +-
 pkgs/by-name/dr/drip/package.nix              |  2 +-
 pkgs/by-name/fo/forgejo-cli/package.nix       |  2 +-
 pkgs/by-name/ma/mandown/package.nix           |  2 +-
 pkgs/by-name/nu/nucleus/package.nix           |  2 +-
 pkgs/by-name/pi/pigment/package.nix           |  2 +-
 pkgs/by-name/po/poliedros/package.nix         |  2 +-
 pkgs/by-name/re/rewaita/package.nix           |  2 +-
 pkgs/by-name/ru/rust-stakeholder/package.nix  |  2 +-
 pkgs/by-name/sl/slacky/package.nix            |  2 +-
 pkgs/by-name/so/sourcepawn-studio/package.nix |  2 +-
 pkgs/by-name/st/starship/package.nix          |  2 +-
 pkgs/by-name/ta/tarts/package.nix             |  2 +-
 pkgs/by-name/te/teleprompter/package.nix      |  2 +-
 pkgs/by-name/tu/tutanota-desktop/package.nix  |  2 +-
 pkgs/by-name/ty/typewriter/package.nix        |  2 +-
 pkgs/by-name/wr/wrkflw/package.nix            |  2 +-
 19 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cd87f8f97907..46b063d95161 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2633,13 +2633,6 @@
     github = "aware70";
     githubId = 7832566;
   };
-  awwpotato = {
-    email = "awwpotato@voidq.com";
-    matrix = "@awwpotato:envs.net";
-    github = "awwpotato";
-    githubId = 153149335;
-    name = "awwpotato";
-  };
   axertheaxe = {
     email = "axertheaxe@proton.me";
     github = "AxerTheAxe";
@@ -5561,6 +5554,13 @@
     githubId = 102048662;
     name = "Dalton Luce";
   };
+  da157 = {
+    email = "da157@voidq.com";
+    matrix = "@awwpotato:envs.net";
+    github = "0xda157";
+    githubId = 153149335;
+    name = "0xda157";
+  };
   dabao1955 = {
     email = "dabao1955@163.com";
     github = "dabao1955";
diff --git a/pkgs/by-name/az/az-pim-cli/package.nix b/pkgs/by-name/az/az-pim-cli/package.nix
index 8451ca93bac7..b77ea0de0c3e 100644
--- a/pkgs/by-name/az/az-pim-cli/package.nix
+++ b/pkgs/by-name/az/az-pim-cli/package.nix
@@ -59,7 +59,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/netr0m/az-pim-cli";
     changelog = "https://github.com/netr0m/az-pim-cli/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.awwpotato ];
+    maintainers = [ lib.maintainers.da157 ];
     mainProgram = "az-pim-cli";
   };
 })
diff --git a/pkgs/by-name/ca/calligraphy/package.nix b/pkgs/by-name/ca/calligraphy/package.nix
index 815923e84192..d67e8edcdfd3 100644
--- a/pkgs/by-name/ca/calligraphy/package.nix
+++ b/pkgs/by-name/ca/calligraphy/package.nix
@@ -60,7 +60,7 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "calligraphy";
     maintainers = with lib.maintainers; [
       aleksana
-      awwpotato
+      da157
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/dr/drip/package.nix b/pkgs/by-name/dr/drip/package.nix
index e0759d4ca862..04c96acf2cde 100644
--- a/pkgs/by-name/dr/drip/package.nix
+++ b/pkgs/by-name/dr/drip/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       rybern
-      awwpotato
+      da157
     ];
   };
 })
diff --git a/pkgs/by-name/fo/forgejo-cli/package.nix b/pkgs/by-name/fo/forgejo-cli/package.nix
index 6f3439873a69..6ee01cf036c0 100644
--- a/pkgs/by-name/fo/forgejo-cli/package.nix
+++ b/pkgs/by-name/fo/forgejo-cli/package.nix
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit
     ];
     maintainers = with lib.maintainers; [
-      awwpotato
+      da157
       isabelroses
     ];
     mainProgram = "fj";
diff --git a/pkgs/by-name/ma/mandown/package.nix b/pkgs/by-name/ma/mandown/package.nix
index 55b57a63e5a4..5b9208d83e25 100644
--- a/pkgs/by-name/ma/mandown/package.nix
+++ b/pkgs/by-name/ma/mandown/package.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20 # or
       mit
     ];
-    maintainers = [ lib.maintainers.awwpotato ];
+    maintainers = [ lib.maintainers.da157 ];
     mainProgram = "mandown";
   };
 })
diff --git a/pkgs/by-name/nu/nucleus/package.nix b/pkgs/by-name/nu/nucleus/package.nix
index 96fd47a7c1fe..1de65f7de02d 100644
--- a/pkgs/by-name/nu/nucleus/package.nix
+++ b/pkgs/by-name/nu/nucleus/package.nix
@@ -60,6 +60,6 @@ python3Packages.buildPythonApplication {
     license = lib.licenses.gpl3Plus;
     mainProgram = "nucleus";
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.awwpotato ];
+    maintainers = [ lib.maintainers.da157 ];
   };
 }
diff --git a/pkgs/by-name/pi/pigment/package.nix b/pkgs/by-name/pi/pigment/package.nix
index 8a62ad321bed..89cfee0bd17e 100644
--- a/pkgs/by-name/pi/pigment/package.nix
+++ b/pkgs/by-name/pi/pigment/package.nix
@@ -64,6 +64,6 @@ python3Packages.buildPythonApplication {
     license = lib.licenses.gpl3Plus;
     mainProgram = "pigment";
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.awwpotato ];
+    maintainers = [ lib.maintainers.da157 ];
   };
 }
diff --git a/pkgs/by-name/po/poliedros/package.nix b/pkgs/by-name/po/poliedros/package.nix
index 48bb166275a2..8ac5093b4f09 100644
--- a/pkgs/by-name/po/poliedros/package.nix
+++ b/pkgs/by-name/po/poliedros/package.nix
@@ -55,6 +55,6 @@ python3Packages.buildPythonApplication {
     changelog = "https://github.com/kriptolix/Poliedros/releases/tag/v${version}";
     license = lib.licenses.gpl3Plus;
     mainProgram = "poliedros";
-    maintainers = [ lib.maintainers.awwpotato ];
+    maintainers = [ lib.maintainers.da157 ];
   };
 }
diff --git a/pkgs/by-name/re/rewaita/package.nix b/pkgs/by-name/re/rewaita/package.nix
index e90782854d23..6fcf29703dea 100644
--- a/pkgs/by-name/re/rewaita/package.nix
+++ b/pkgs/by-name/re/rewaita/package.nix
@@ -72,7 +72,7 @@ python3Packages.buildPythonApplication {
     mainProgram = "rewaita";
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      awwpotato
+      da157
       getchoo
     ];
   };
diff --git a/pkgs/by-name/ru/rust-stakeholder/package.nix b/pkgs/by-name/ru/rust-stakeholder/package.nix
index b0b8472d6723..209e31b56a87 100644
--- a/pkgs/by-name/ru/rust-stakeholder/package.nix
+++ b/pkgs/by-name/ru/rust-stakeholder/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage {
     description = "Generate impressive-looking terminal output to look busy when stakeholders walk by";
     homepage = "https://github.com/giacomo-b/rust-stakeholder";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.awwpotato ];
+    maintainers = [ lib.maintainers.da157 ];
     mainProgram = "rust-stakeholder";
   };
 }
diff --git a/pkgs/by-name/sl/slacky/package.nix b/pkgs/by-name/sl/slacky/package.nix
index 8686481126f0..8d496e842464 100644
--- a/pkgs/by-name/sl/slacky/package.nix
+++ b/pkgs/by-name/sl/slacky/package.nix
@@ -70,7 +70,7 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://github.com/andirsun/Slacky";
     changelog = "https://github.com/andirsun/Slacky/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ awwpotato ];
+    maintainers = with lib.maintainers; [ da157 ];
     platforms = lib.platforms.linux;
     mainProgram = "slacky";
   };
diff --git a/pkgs/by-name/so/sourcepawn-studio/package.nix b/pkgs/by-name/so/sourcepawn-studio/package.nix
index b2c65c0c7a50..d0ad1266047d 100644
--- a/pkgs/by-name/so/sourcepawn-studio/package.nix
+++ b/pkgs/by-name/so/sourcepawn-studio/package.nix
@@ -36,6 +36,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://sarrus1.github.io/sourcepawn-studio/";
     changelog = "https://github.com/Sarrus1/sourcepawn-studio/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.awwpotato ];
+    maintainers = [ lib.maintainers.da157 ];
   };
 })
diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
index 9195f9d024dc..596a22c6d1e7 100644
--- a/pkgs/by-name/st/starship/package.nix
+++ b/pkgs/by-name/st/starship/package.nix
@@ -65,7 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       danth
       Br1ght0ne
       Frostman
-      awwpotato
+      da157
       sigmasquadron
     ];
     mainProgram = "starship";
diff --git a/pkgs/by-name/ta/tarts/package.nix b/pkgs/by-name/ta/tarts/package.nix
index e6c8cbb5051b..59785e43a152 100644
--- a/pkgs/by-name/ta/tarts/package.nix
+++ b/pkgs/by-name/ta/tarts/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage {
     description = "Screen saves and visual effects for your terminal";
     homepage = "https://github.com/oiwn/tarts";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.awwpotato ];
+    maintainers = [ lib.maintainers.da157 ];
     mainProgram = "tarts";
   };
 }
diff --git a/pkgs/by-name/te/teleprompter/package.nix b/pkgs/by-name/te/teleprompter/package.nix
index 6ca518f821e2..50b602c81591 100644
--- a/pkgs/by-name/te/teleprompter/package.nix
+++ b/pkgs/by-name/te/teleprompter/package.nix
@@ -57,6 +57,6 @@ python3Packages.buildPythonApplication {
     changelog = "https://github.com/Nokse22/teleprompter/releases/tag/v${version}";
     license = lib.licenses.gpl3Plus;
     mainProgram = "teleprompter";
-    maintainers = [ lib.maintainers.awwpotato ];
+    maintainers = [ lib.maintainers.da157 ];
   };
 }
diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index 3d7987579513..4aa4f6cc0020 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -47,7 +47,7 @@ appimageTools.wrapType2 rec {
     license = lib.licenses.gpl3Only;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [
-      awwpotato
+      da157
       s0ssh
     ];
     mainProgram = "tutanota-desktop";
diff --git a/pkgs/by-name/ty/typewriter/package.nix b/pkgs/by-name/ty/typewriter/package.nix
index f45935c8b31f..706257a3a2e6 100644
--- a/pkgs/by-name/ty/typewriter/package.nix
+++ b/pkgs/by-name/ty/typewriter/package.nix
@@ -63,6 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://gitlab.gnome.org/JanGernert/typewriter/-/releases/v.${finalAttrs.version}";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.awwpotato ];
+    maintainers = [ lib.maintainers.da157 ];
   };
 })
diff --git a/pkgs/by-name/wr/wrkflw/package.nix b/pkgs/by-name/wr/wrkflw/package.nix
index 3ea67f6f612a..e25162c64481 100644
--- a/pkgs/by-name/wr/wrkflw/package.nix
+++ b/pkgs/by-name/wr/wrkflw/package.nix
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/bahdotsh/wrkflw/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      awwpotato
+      da157
       FKouhai
       tebriel
     ];
