From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop yvnth
Date: Tue, 08 Sep 2026 18:45:58 +0000
Message-ID: <561370.patch.79f5eee53e8d@nixpkgs.nixlore.dev>
In-Reply-To: <561370@nixpkgs.nixlore.dev>
References: <561370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561370/commits/79f5eee53e8d58b810a4100f08e89f9cbaad26ca
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                 | 6 ------
 nixos/modules/programs/wayland/sway.nix         | 2 +-
 pkgs/by-name/ca/cargo-seek/package.nix          | 2 +-
 pkgs/by-name/jd/jdt-language-server/package.nix | 1 -
 pkgs/by-name/ju/just/package.nix                | 1 -
 pkgs/by-name/la/lazydocker/package.nix          | 5 +----
 pkgs/by-name/lu/lua-language-server/package.nix | 5 +----
 pkgs/by-name/mi/miru/package.nix                | 2 +-
 pkgs/by-name/po/pokego/package.nix              | 2 +-
 pkgs/by-name/po/postman/package.nix             | 1 -
 pkgs/by-name/sc/scenefx/package.nix             | 5 +----
 pkgs/by-name/sw/sway-unwrapped/package.nix      | 5 +----
 pkgs/by-name/sw/swayidle/package.nix            | 5 +----
 pkgs/by-name/sw/swaylock/package.nix            | 5 +----
 pkgs/by-name/to/tombi/package.nix               | 1 -
 pkgs/by-name/we/wezterm/package.nix             | 5 +----
 16 files changed, 11 insertions(+), 42 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 599e79d45e15..8767846306c0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -32198,12 +32198,6 @@
     githubId = 65394961;
     name = "Yves Straten";
   };
-  yvnth = {
-    email = "yashupress@gmail.com";
-    github = "yvnth";
-    githubId = 201552597;
-    name = "Yashwanth Prasannakumar";
-  };
   yzx9 = {
     email = "yuan.zx@outlook.com";
     github = "yzx9";
diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
index 58a34f695809..14f695e1deab 100644
--- a/nixos/modules/programs/wayland/sway.nix
+++ b/nixos/modules/programs/wayland/sway.nix
@@ -204,5 +204,5 @@ in
     ]
   );
 
-  meta.maintainers = with lib.maintainers; [ yvnth ];
+  meta.maintainers = [ ];
 }
diff --git a/pkgs/by-name/ca/cargo-seek/package.nix b/pkgs/by-name/ca/cargo-seek/package.nix
index 3528637eed59..62f021e030f1 100644
--- a/pkgs/by-name/ca/cargo-seek/package.nix
+++ b/pkgs/by-name/ca/cargo-seek/package.nix
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/tareqimbasher/cargo-seek";
     changelog = "https://github.com/tareqimbasher/cargo-seek/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ yvnth ];
+    maintainers = [ ];
     mainProgram = "cargo-seek";
   };
 })
diff --git a/pkgs/by-name/jd/jdt-language-server/package.nix b/pkgs/by-name/jd/jdt-language-server/package.nix
index e169a8c0e37d..12d8628926d6 100644
--- a/pkgs/by-name/jd/jdt-language-server/package.nix
+++ b/pkgs/by-name/jd/jdt-language-server/package.nix
@@ -63,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       matt-snider
       wenjinnn
-      yvnth
     ];
     platforms = lib.platforms.all;
     mainProgram = "jdtls";
diff --git a/pkgs/by-name/ju/just/package.nix b/pkgs/by-name/ju/just/package.nix
index cf17f37ceff4..1cf17a6dcbcb 100644
--- a/pkgs/by-name/ju/just/package.nix
+++ b/pkgs/by-name/ju/just/package.nix
@@ -117,7 +117,6 @@ rustPlatform.buildRustPackage {
       jk
       ryan4yin
       xrelkd
-      yvnth
     ];
     mainProgram = "just";
   };
diff --git a/pkgs/by-name/la/lazydocker/package.nix b/pkgs/by-name/la/lazydocker/package.nix
index db5312136836..eba84b2b84da 100644
--- a/pkgs/by-name/la/lazydocker/package.nix
+++ b/pkgs/by-name/la/lazydocker/package.nix
@@ -42,10 +42,7 @@ buildGoModule (finalAttrs: {
     description = "Simple terminal UI for both docker and docker-compose";
     homepage = "https://github.com/jesseduffield/lazydocker";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      das-g
-      yvnth
-    ];
+    maintainers = with lib.maintainers; [ das-g ];
     mainProgram = "lazydocker";
   };
 })
diff --git a/pkgs/by-name/lu/lua-language-server/package.nix b/pkgs/by-name/lu/lua-language-server/package.nix
index e7a178978608..78e4996e66c0 100644
--- a/pkgs/by-name/lu/lua-language-server/package.nix
+++ b/pkgs/by-name/lu/lua-language-server/package.nix
@@ -156,10 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/luals/lua-language-server";
     changelog = "https://github.com/LuaLS/lua-language-server/blob/${finalAttrs.version}/changelog.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      gepbird
-      yvnth
-    ];
+    maintainers = with lib.maintainers; [ gepbird ];
     mainProgram = "lua-language-server";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
diff --git a/pkgs/by-name/mi/miru/package.nix b/pkgs/by-name/mi/miru/package.nix
index 9ef7f12202c3..2d480ce98a04 100644
--- a/pkgs/by-name/mi/miru/package.nix
+++ b/pkgs/by-name/mi/miru/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://codeberg.org/Vaishnav-Sabari-Girish/miru";
     changelog = "https://codeberg.org/Vaishnav-Sabari-Girish/miru/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ yvnth ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "miru-daemon";
   };
diff --git a/pkgs/by-name/po/pokego/package.nix b/pkgs/by-name/po/pokego/package.nix
index 41f961839fe7..66b273fd1a72 100644
--- a/pkgs/by-name/po/pokego/package.nix
+++ b/pkgs/by-name/po/pokego/package.nix
@@ -54,6 +54,6 @@ buildGo127Module (finalAttrs: {
     license = lib.licenses.gpl3Only;
     mainProgram = "pokego";
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ yvnth ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/po/postman/package.nix b/pkgs/by-name/po/postman/package.nix
index c47f29741297..11bb67760bec 100644
--- a/pkgs/by-name/po/postman/package.nix
+++ b/pkgs/by-name/po/postman/package.nix
@@ -58,7 +58,6 @@ let
       Crafter
       evanjs
       johnrichardrinehart
-      yvnth
     ];
     platforms = [
       "aarch64-darwin"
diff --git a/pkgs/by-name/sc/scenefx/package.nix b/pkgs/by-name/sc/scenefx/package.nix
index e323bf1eb90c..646e0e1156f6 100644
--- a/pkgs/by-name/sc/scenefx/package.nix
+++ b/pkgs/by-name/sc/scenefx/package.nix
@@ -68,10 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = finalAttrs.src.meta.homepage;
     license = lib.licenses.mit;
     mainProgram = "scenefx";
-    maintainers = with lib.maintainers; [
-      swarsel
-      yvnth
-    ];
+    maintainers = with lib.maintainers; [ swarsel ];
     pkgConfigModules = [ "scenefx-${lib.versions.majorMinor finalAttrs.version}" ];
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
index 482dc5d24269..3a83dac0c015 100644
--- a/pkgs/by-name/sw/sway-unwrapped/package.nix
+++ b/pkgs/by-name/sw/sway-unwrapped/package.nix
@@ -139,10 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/swaywm/sway/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux ++ lib.platforms.freebsd;
-    maintainers = with lib.maintainers; [
-      c6rg0
-      yvnth
-    ];
+    maintainers = with lib.maintainers; [ c6rg0 ];
     mainProgram = "sway";
   };
 })
diff --git a/pkgs/by-name/sw/swayidle/package.nix b/pkgs/by-name/sw/swayidle/package.nix
index 77d44b1b05df..735398a16c66 100644
--- a/pkgs/by-name/sw/swayidle/package.nix
+++ b/pkgs/by-name/sw/swayidle/package.nix
@@ -60,10 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.mit;
     mainProgram = "swayidle";
-    maintainers = with lib.maintainers; [
-      wineee
-      yvnth
-    ];
+    maintainers = with lib.maintainers; [ wineee ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/sw/swaylock/package.nix b/pkgs/by-name/sw/swaylock/package.nix
index 33417c22fbfe..562f1270eeb3 100644
--- a/pkgs/by-name/sw/swaylock/package.nix
+++ b/pkgs/by-name/sw/swaylock/package.nix
@@ -67,9 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "swaylock";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      wineee
-      yvnth
-    ];
+    maintainers = with lib.maintainers; [ wineee ];
   };
 })
diff --git a/pkgs/by-name/to/tombi/package.nix b/pkgs/by-name/to/tombi/package.nix
index b5ddada95e8a..f488c823fbaf 100644
--- a/pkgs/by-name/to/tombi/package.nix
+++ b/pkgs/by-name/to/tombi/package.nix
@@ -55,7 +55,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       faukah
       psibi
-      yvnth
     ];
     mainProgram = "tombi";
   };
diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 1d4e86d86894..5fd4299b85e3 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -169,9 +169,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://wezterm.org";
     license = lib.licenses.mit;
     mainProgram = "wezterm";
-    maintainers = with lib.maintainers; [
-      SuperSandro2000
-      yvnth
-    ];
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
 })
