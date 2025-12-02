From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] maintainers: drop Br1ght0ne
Date: Tue, 02 Dec 2025 20:48:26 +0000
Message-ID: <467259.patch.53d55066d21c@nixpkgs.nixlore.dev>
In-Reply-To: <467259@nixpkgs.nixlore.dev>
References: <467259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467259/commits/53d55066d21c5c9f3179cbd5e63de091263ca311
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reacted to 2 out of 223 maintainer pings in the least 180 days.
---
 maintainers/github-teams.json                        | 2 --
 maintainers/maintainer-list.nix                      | 7 -------
 nixos/modules/programs/bandwhich.nix                 | 1 -
 nixos/modules/services/search/meilisearch.nix        | 1 -
 nixos/tests/caddy.nix                                | 1 -
 nixos/tests/meilisearch.nix                          | 1 -
 pkgs/by-name/_3/_3mux/package.nix                    | 1 -
 pkgs/by-name/_6/_6tunnel/package.nix                 | 1 -
 pkgs/by-name/ac/act/package.nix                      | 1 -
 pkgs/by-name/ak/akira-unstable/package.nix           | 4 +---
 pkgs/by-name/al/alacritty/package.nix                | 1 -
 pkgs/by-name/an/antibody/package.nix                 | 1 -
 pkgs/by-name/ar/aria2/package.nix                    | 1 -
 pkgs/by-name/ba/bandwhich/package.nix                | 3 +--
 pkgs/by-name/ca/caddy/package.nix                    | 1 -
 pkgs/by-name/ca/cargo-cache/package.nix              | 1 -
 pkgs/by-name/ca/cargo-deb/package.nix                | 1 -
 pkgs/by-name/ca/cargo-edit/package.nix               | 1 -
 pkgs/by-name/ca/cargo-update/package.nix             | 1 -
 pkgs/by-name/do/docker-slim/package.nix              | 1 -
 pkgs/by-name/dr/drill/package.nix                    | 1 -
 pkgs/by-name/em/emplace/package.nix                  | 1 -
 pkgs/by-name/ep/epr/package.nix                      | 1 -
 pkgs/by-name/fi/findomain/package.nix                | 4 +---
 pkgs/by-name/fr/frp/package.nix                      | 1 -
 pkgs/by-name/fs/fselect/package.nix                  | 1 -
 pkgs/by-name/fu/fusuma/package.nix                   | 1 -
 pkgs/by-name/fz/fzf/package.nix                      | 1 -
 pkgs/by-name/gi/gitui/package.nix                    | 1 -
 pkgs/by-name/gl/glow/package.nix                     | 1 -
 pkgs/by-name/he/hey/package.nix                      | 1 -
 pkgs/by-name/hu/hugo/package.nix                     | 1 -
 pkgs/by-name/hy/hydroxide/package.nix                | 1 -
 pkgs/by-name/in/intermodal/package.nix               | 1 -
 pkgs/by-name/ko/kondo/package.nix                    | 1 -
 pkgs/by-name/la/lazydocker/package.nix               | 1 -
 pkgs/by-name/la/lazygit/package.nix                  | 1 -
 pkgs/by-name/le/lemmeknow/package.nix                | 4 +---
 pkgs/by-name/li/lite/package.nix                     | 1 -
 pkgs/by-name/me/metal-cli/package.nix                | 1 -
 pkgs/by-name/mo/monolith/package.nix                 | 1 -
 pkgs/by-name/mu/mullvad-vpn/package.nix              | 1 -
 pkgs/by-name/mu/muonlang/package.nix                 | 1 -
 pkgs/by-name/ne/nebula/package.nix                   | 1 -
 pkgs/by-name/ne/neo-cowsay/package.nix               | 1 -
 pkgs/by-name/nn/nnn/package.nix                      | 1 -
 pkgs/by-name/on/onefetch/package.nix                 | 1 -
 pkgs/by-name/oq/oq/package.nix                       | 1 -
 pkgs/by-name/ov/overcommit/package.nix               | 1 -
 pkgs/by-name/pg/pg_flame/package.nix                 | 1 -
 pkgs/by-name/po/polybar/package.nix                  | 1 -
 pkgs/by-name/pr/procs/package.nix                    | 1 -
 pkgs/by-name/ri/rink/package.nix                     | 1 -
 pkgs/by-name/rq/rq/package.nix                       | 1 -
 pkgs/by-name/ru/run/package.nix                      | 1 -
 pkgs/by-name/ru/ruplacer/package.nix                 | 1 -
 pkgs/by-name/rx/rx/package.nix                       | 1 -
 pkgs/by-name/sc/scc/package.nix                      | 1 -
 pkgs/by-name/sd/sd/package.nix                       | 1 -
 pkgs/by-name/so/sozu/package.nix                     | 1 -
 pkgs/by-name/sp/spotifyd/package.nix                 | 1 -
 pkgs/by-name/st/starship/package.nix                 | 1 -
 pkgs/by-name/su/subfinder/package.nix                | 1 -
 pkgs/by-name/te/termius/package.nix                  | 1 -
 pkgs/by-name/th/thicket/package.nix                  | 1 -
 pkgs/by-name/ti/tiny/package.nix                     | 4 +---
 pkgs/by-name/tm/tmatrix/package.nix                  | 1 -
 pkgs/by-name/tu/tuir/package.nix                     | 1 -
 pkgs/by-name/tu/tunnelto/package.nix                 | 1 -
 pkgs/by-name/ty/tydra/package.nix                    | 1 -
 pkgs/by-name/vu/vultr-cli/package.nix                | 1 -
 pkgs/by-name/wa/wasmer/package.nix                   | 1 -
 pkgs/by-name/we/websocat/package.nix                 | 1 -
 pkgs/by-name/wr/wrangler_1/package.nix               | 1 -
 pkgs/development/libraries/hyphen/default.nix        | 1 -
 pkgs/development/python-modules/ueberzug/default.nix | 1 -
 pkgs/shells/nushell/default.nix                      | 1 -
 pkgs/tools/security/keybase/default.nix              | 1 -
 pkgs/tools/security/keybase/gui.nix                  | 1 -
 79 files changed, 5 insertions(+), 95 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index 77f68a37f2ff..500bd05ab5f6 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -61,7 +61,6 @@
       "happysalada": 5317234
     },
     "members": {
-      "Br1ght0ne": 12615679,
       "DianaOlympos": 15774340,
       "adamcstephens": 2071575,
       "ankhers": 750786,
@@ -146,7 +145,6 @@
       "peterhoeg": 722550
     },
     "members": {
-      "Br1ght0ne": 12615679,
       "manveru": 3507
     },
     "name": "crystal-lang"
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c873665af2d4..82689502e79f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3766,13 +3766,6 @@
     githubId = 140968250;
     keys = [ { fingerprint = "8321 ED3A 8DB9 99A5 1F3B  F80F F268 2914 EA42 DE26"; } ];
   };
-  Br1ght0ne = {
-    email = "brightone@protonmail.com";
-    github = "Br1ght0ne";
-    githubId = 12615679;
-    name = "Oleksii Filonenko";
-    keys = [ { fingerprint = "F549 3B7F 9372 5578 FDD3  D0B8 A1BC 8428 323E CFE8"; } ];
-  };
   br337 = {
     email = "brian.porumb@proton.me";
     github = "br337";
diff --git a/nixos/modules/programs/bandwhich.nix b/nixos/modules/programs/bandwhich.nix
index 2136a84c3209..ff1f4801c5bb 100644
--- a/nixos/modules/programs/bandwhich.nix
+++ b/nixos/modules/programs/bandwhich.nix
@@ -9,7 +9,6 @@ let
   cfg = config.programs.bandwhich;
 in
 {
-  meta.maintainers = with lib.maintainers; [ Br1ght0ne ];
 
   options = {
     programs.bandwhich = {
diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
index d58ed0f7c7e4..fd0dccbb306f 100644
--- a/nixos/modules/services/search/meilisearch.nix
+++ b/nixos/modules/services/search/meilisearch.nix
@@ -54,7 +54,6 @@ let
 in
 {
   meta.maintainers = with lib.maintainers; [
-    Br1ght0ne
     happysalada
   ];
   meta.doc = ./meilisearch.md;
diff --git a/nixos/tests/caddy.nix b/nixos/tests/caddy.nix
index 0b216c439bda..97658291d4e3 100644
--- a/nixos/tests/caddy.nix
+++ b/nixos/tests/caddy.nix
@@ -3,7 +3,6 @@
   name = "caddy";
   meta = with pkgs.lib.maintainers; {
     maintainers = [
-      Br1ght0ne
       stepbrobd
     ];
   };
diff --git a/nixos/tests/meilisearch.nix b/nixos/tests/meilisearch.nix
index 9a27fd05800c..ea7959a22619 100644
--- a/nixos/tests/meilisearch.nix
+++ b/nixos/tests/meilisearch.nix
@@ -12,7 +12,6 @@ let
 in
 {
   name = "meilisearch";
-  meta.maintainers = with lib.maintainers; [ Br1ght0ne ];
 
   nodes.machine =
     { ... }:
diff --git a/pkgs/by-name/_3/_3mux/package.nix b/pkgs/by-name/_3/_3mux/package.nix
index 8f72b9b32d97..b130f4b861f5 100644
--- a/pkgs/by-name/_3/_3mux/package.nix
+++ b/pkgs/by-name/_3/_3mux/package.nix
@@ -61,7 +61,6 @@ buildGoModule rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       aaronjanse
-      Br1ght0ne
     ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/_6/_6tunnel/package.nix b/pkgs/by-name/_6/_6tunnel/package.nix
index 4e4da7039586..29fcdc928f63 100644
--- a/pkgs/by-name/_6/_6tunnel/package.nix
+++ b/pkgs/by-name/_6/_6tunnel/package.nix
@@ -24,7 +24,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/wojtekka/6tunnel";
     changelog = "https://github.com/wojtekka/6tunnel/blob/${version}/ChangeLog";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ Br1ght0ne ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/ac/act/package.nix b/pkgs/by-name/ac/act/package.nix
index 9563f50ebcdd..c7020e8af676 100644
--- a/pkgs/by-name/ac/act/package.nix
+++ b/pkgs/by-name/ac/act/package.nix
@@ -46,7 +46,6 @@ buildGoModule {
     changelog = "https://github.com/nektos/act/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      Br1ght0ne
       kashw2
     ];
   };
diff --git a/pkgs/by-name/ak/akira-unstable/package.nix b/pkgs/by-name/ak/akira-unstable/package.nix
index c83a3c759b0b..9256ce3914c1 100644
--- a/pkgs/by-name/ak/akira-unstable/package.nix
+++ b/pkgs/by-name/ak/akira-unstable/package.nix
@@ -68,9 +68,7 @@ stdenv.mkDerivation rec {
     description = "Native Linux Design application built in Vala and GTK";
     homepage = "https://github.com/akiraux/Akira";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      Br1ght0ne
-    ];
+    maintainers = [ ];
     teams = [ teams.pantheon ];
     platforms = platforms.linux;
     mainProgram = "com.github.akiraux.akira";
diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
index 1614c54183c7..c2fc017a3740 100644
--- a/pkgs/by-name/al/alacritty/package.nix
+++ b/pkgs/by-name/al/alacritty/package.nix
@@ -161,7 +161,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       with lib.maintainers;
       if !withGraphics then
         [
-          Br1ght0ne
           rvdp
         ]
       else
diff --git a/pkgs/by-name/an/antibody/package.nix b/pkgs/by-name/an/antibody/package.nix
index a526eadc61ae..d013cc767dc4 100644
--- a/pkgs/by-name/an/antibody/package.nix
+++ b/pkgs/by-name/an/antibody/package.nix
@@ -31,7 +31,6 @@ buildGoModule rec {
     mainProgram = "antibody";
     homepage = "https://github.com/getantibody/antibody";
     license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne ];
 
     # golang.org/x/sys needs to be updated due to:
     #
diff --git a/pkgs/by-name/ar/aria2/package.nix b/pkgs/by-name/ar/aria2/package.nix
index aaab59f0fb4c..6eb58a32fb3e 100644
--- a/pkgs/by-name/ar/aria2/package.nix
+++ b/pkgs/by-name/ar/aria2/package.nix
@@ -77,7 +77,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
-      Br1ght0ne
       koral
       timhae
     ];
diff --git a/pkgs/by-name/ba/bandwhich/package.nix b/pkgs/by-name/ba/bandwhich/package.nix
index f88ee2795720..d3ff5f1baf73 100644
--- a/pkgs/by-name/ba/bandwhich/package.nix
+++ b/pkgs/by-name/ba/bandwhich/package.nix
@@ -48,8 +48,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/imsnif/bandwhich";
     changelog = "https://github.com/imsnif/bandwhich/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      Br1ght0ne
+    maintainers = [
     ];
     platforms = lib.platforms.unix;
     mainProgram = "bandwhich";
diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index 87ab46c64e38..714f07a606b6 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -94,7 +94,6 @@ buildGo125Module (finalAttrs: {
     license = lib.licenses.asl20;
     mainProgram = "caddy";
     maintainers = with lib.maintainers; [
-      Br1ght0ne
       stepbrobd
       techknowlogick
       ryan4yin
diff --git a/pkgs/by-name/ca/cargo-cache/package.nix b/pkgs/by-name/ca/cargo-cache/package.nix
index adb7d99abb9a..43f827d1ad55 100644
--- a/pkgs/by-name/ca/cargo-cache/package.nix
+++ b/pkgs/by-name/ca/cargo-cache/package.nix
@@ -34,7 +34,6 @@ rustPlatform.buildRustPackage rec {
       mit
     ];
     maintainers = with maintainers; [
-      Br1ght0ne
       matthiasbeyer
     ];
   };
diff --git a/pkgs/by-name/ca/cargo-deb/package.nix b/pkgs/by-name/ca/cargo-deb/package.nix
index adbde81caf1e..ae3f8f99a351 100644
--- a/pkgs/by-name/ca/cargo-deb/package.nix
+++ b/pkgs/by-name/ca/cargo-deb/package.nix
@@ -53,7 +53,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/kornelski/cargo-deb";
     license = licenses.mit;
     maintainers = with maintainers; [
-      Br1ght0ne
       matthiasbeyer
     ];
   };
diff --git a/pkgs/by-name/ca/cargo-edit/package.nix b/pkgs/by-name/ca/cargo-edit/package.nix
index 523d18ea52f0..facc5772dae0 100644
--- a/pkgs/by-name/ca/cargo-edit/package.nix
+++ b/pkgs/by-name/ca/cargo-edit/package.nix
@@ -38,7 +38,6 @@ rustPlatform.buildRustPackage rec {
       mit
     ];
     maintainers = with lib.maintainers; [
-      Br1ght0ne
       gerschtli
       jb55
       killercup
diff --git a/pkgs/by-name/ca/cargo-update/package.nix b/pkgs/by-name/ca/cargo-update/package.nix
index 624f19bfb122..bede52d76dd5 100644
--- a/pkgs/by-name/ca/cargo-update/package.nix
+++ b/pkgs/by-name/ca/cargo-update/package.nix
@@ -67,7 +67,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       gerschtli
-      Br1ght0ne
       johntitor
       matthiasbeyer
     ];
diff --git a/pkgs/by-name/do/docker-slim/package.nix b/pkgs/by-name/do/docker-slim/package.nix
index e2102287523d..533f452d2530 100644
--- a/pkgs/by-name/do/docker-slim/package.nix
+++ b/pkgs/by-name/do/docker-slim/package.nix
@@ -50,7 +50,6 @@ buildGoModule rec {
     changelog = "https://github.com/slimtoolkit/slim/raw/${version}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      Br1ght0ne
       mbrgm
     ];
   };
diff --git a/pkgs/by-name/dr/drill/package.nix b/pkgs/by-name/dr/drill/package.nix
index de18c599c6fa..1d34b5cdee28 100644
--- a/pkgs/by-name/dr/drill/package.nix
+++ b/pkgs/by-name/dr/drill/package.nix
@@ -35,7 +35,6 @@ rustPlatform.buildRustPackage rec {
     description = "HTTP load testing application inspired by Ansible syntax";
     homepage = "https://github.com/fcsonline/drill";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ Br1ght0ne ];
     mainProgram = "drill";
   };
 }
diff --git a/pkgs/by-name/em/emplace/package.nix b/pkgs/by-name/em/emplace/package.nix
index 379743967b74..beb6be6f5e97 100644
--- a/pkgs/by-name/em/emplace/package.nix
+++ b/pkgs/by-name/em/emplace/package.nix
@@ -29,7 +29,6 @@ rustPlatform.buildRustPackage rec {
     description = "Mirror installed software on multiple machines";
     homepage = "https://github.com/tversteeg/emplace";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ Br1ght0ne ];
     mainProgram = "emplace";
   };
 }
diff --git a/pkgs/by-name/ep/epr/package.nix b/pkgs/by-name/ep/epr/package.nix
index 520237e7e018..1a457a0b3710 100644
--- a/pkgs/by-name/ep/epr/package.nix
+++ b/pkgs/by-name/ep/epr/package.nix
@@ -25,7 +25,6 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "epr";
     homepage = "https://github.com/wustho/epr";
     license = licenses.mit;
-    maintainers = [ maintainers.Br1ght0ne ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/fi/findomain/package.nix b/pkgs/by-name/fi/findomain/package.nix
index 1c50809aad03..3da867a7df19 100644
--- a/pkgs/by-name/fi/findomain/package.nix
+++ b/pkgs/by-name/fi/findomain/package.nix
@@ -42,9 +42,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/Findomain/Findomain";
     changelog = "https://github.com/Findomain/Findomain/releases/tag/${version}";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      Br1ght0ne
-    ];
+    maintainers = [ ];
     mainProgram = "findomain";
   };
 }
diff --git a/pkgs/by-name/fr/frp/package.nix b/pkgs/by-name/fr/frp/package.nix
index 74f9021d1c26..82ee82d47d6b 100644
--- a/pkgs/by-name/fr/frp/package.nix
+++ b/pkgs/by-name/fr/frp/package.nix
@@ -39,6 +39,5 @@ buildGoModule (finalAttrs: {
     '';
     homepage = "https://github.com/fatedier/frp";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ Br1ght0ne ];
   };
 })
diff --git a/pkgs/by-name/fs/fselect/package.nix b/pkgs/by-name/fs/fselect/package.nix
index a950a00c56c7..6eaff3761e30 100644
--- a/pkgs/by-name/fs/fselect/package.nix
+++ b/pkgs/by-name/fs/fselect/package.nix
@@ -35,7 +35,6 @@ rustPlatform.buildRustPackage rec {
       mit
     ];
     maintainers = with maintainers; [
-      Br1ght0ne
       matthiasbeyer
     ];
     mainProgram = "fselect";
diff --git a/pkgs/by-name/fu/fusuma/package.nix b/pkgs/by-name/fu/fusuma/package.nix
index 727931ef2a1c..c6fa7961e736 100644
--- a/pkgs/by-name/fu/fusuma/package.nix
+++ b/pkgs/by-name/fu/fusuma/package.nix
@@ -32,7 +32,6 @@ bundlerApp rec {
     license = licenses.mit;
     maintainers = with maintainers; [
       nicknovitski
-      Br1ght0ne
     ];
     platforms = platforms.linux;
   };
diff --git a/pkgs/by-name/fz/fzf/package.nix b/pkgs/by-name/fz/fzf/package.nix
index 7a7911d600ae..ad81782efa2e 100644
--- a/pkgs/by-name/fz/fzf/package.nix
+++ b/pkgs/by-name/fz/fzf/package.nix
@@ -85,7 +85,6 @@ buildGoModule rec {
     homepage = "https://github.com/junegunn/fzf";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      Br1ght0ne
       ma27
       zowoq
     ];
diff --git a/pkgs/by-name/gi/gitui/package.nix b/pkgs/by-name/gi/gitui/package.nix
index 8abe536cbb67..63b193d3c3f1 100644
--- a/pkgs/by-name/gi/gitui/package.nix
+++ b/pkgs/by-name/gi/gitui/package.nix
@@ -79,7 +79,6 @@ rustPlatform.buildRustPackage {
     license = lib.licenses.mit;
     mainProgram = "gitui";
     maintainers = with lib.maintainers; [
-      Br1ght0ne
       yanganto
       mfrw
     ];
diff --git a/pkgs/by-name/gl/glow/package.nix b/pkgs/by-name/gl/glow/package.nix
index f18173ed1769..238f2b8c1c11 100644
--- a/pkgs/by-name/gl/glow/package.nix
+++ b/pkgs/by-name/gl/glow/package.nix
@@ -41,7 +41,6 @@ buildGoModule rec {
     homepage = "https://github.com/charmbracelet/glow";
     changelog = "https://github.com/charmbracelet/glow/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ Br1ght0ne ];
     mainProgram = "glow";
   };
 }
diff --git a/pkgs/by-name/he/hey/package.nix b/pkgs/by-name/he/hey/package.nix
index 18cf86788dd1..64b12a0576e2 100644
--- a/pkgs/by-name/he/hey/package.nix
+++ b/pkgs/by-name/he/hey/package.nix
@@ -21,7 +21,6 @@ buildGoModule rec {
     description = "HTTP load generator, ApacheBench (ab) replacement";
     homepage = "https://github.com/rakyll/hey";
     license = licenses.asl20;
-    maintainers = with maintainers; [ Br1ght0ne ];
     mainProgram = "hey";
   };
 }
diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index 751af66bee41..a9bbe0138ef8 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -81,7 +81,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     mainProgram = "hugo";
     maintainers = with lib.maintainers; [
-      Br1ght0ne
       Frostman
       savtrip
     ];
diff --git a/pkgs/by-name/hy/hydroxide/package.nix b/pkgs/by-name/hy/hydroxide/package.nix
index 226198d7de63..8719e19d5cbb 100644
--- a/pkgs/by-name/hy/hydroxide/package.nix
+++ b/pkgs/by-name/hy/hydroxide/package.nix
@@ -25,7 +25,6 @@ buildGoModule rec {
     description = "Third-party, open-source ProtonMail bridge";
     homepage = "https://github.com/emersion/hydroxide";
     license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne ];
     mainProgram = "hydroxide";
   };
 }
diff --git a/pkgs/by-name/in/intermodal/package.nix b/pkgs/by-name/in/intermodal/package.nix
index 70dd7b8e3dfe..269be12147f6 100644
--- a/pkgs/by-name/in/intermodal/package.nix
+++ b/pkgs/by-name/in/intermodal/package.nix
@@ -39,7 +39,6 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/casey/intermodal/releases/tag/v${version}";
     license = lib.licenses.cc0;
     maintainers = with lib.maintainers; [
-      Br1ght0ne
       xrelkd
     ];
     mainProgram = "imdl";
diff --git a/pkgs/by-name/ko/kondo/package.nix b/pkgs/by-name/ko/kondo/package.nix
index 842c671f5248..ac2eacf16ce3 100644
--- a/pkgs/by-name/ko/kondo/package.nix
+++ b/pkgs/by-name/ko/kondo/package.nix
@@ -32,7 +32,6 @@ rustPlatform.buildRustPackage rec {
     description = "Save disk space by cleaning unneeded files from software projects";
     homepage = "https://github.com/tbillington/kondo";
     license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne ];
     mainProgram = "kondo";
   };
 }
diff --git a/pkgs/by-name/la/lazydocker/package.nix b/pkgs/by-name/la/lazydocker/package.nix
index 54fb96c135e3..84972f30960c 100644
--- a/pkgs/by-name/la/lazydocker/package.nix
+++ b/pkgs/by-name/la/lazydocker/package.nix
@@ -44,7 +44,6 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = with maintainers; [
       das-g
-      Br1ght0ne
     ];
     mainProgram = "lazydocker";
   };
diff --git a/pkgs/by-name/la/lazygit/package.nix b/pkgs/by-name/la/lazygit/package.nix
index 1423fc6ed02a..1e24d3dc7c0d 100644
--- a/pkgs/by-name/la/lazygit/package.nix
+++ b/pkgs/by-name/la/lazygit/package.nix
@@ -42,7 +42,6 @@ buildGoModule rec {
     changelog = "https://github.com/jesseduffield/lazygit/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      Br1ght0ne
       equirosa
       khaneliman
       starsep
diff --git a/pkgs/by-name/le/lemmeknow/package.nix b/pkgs/by-name/le/lemmeknow/package.nix
index 79ab202b0b95..178ddb6c29cf 100644
--- a/pkgs/by-name/le/lemmeknow/package.nix
+++ b/pkgs/by-name/le/lemmeknow/package.nix
@@ -20,9 +20,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/swanandx/lemmeknow";
     changelog = "https://github.com/swanandx/lemmeknow/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      Br1ght0ne
-    ];
+    maintainers = [ ];
     mainProgram = "lemmeknow";
   };
 }
diff --git a/pkgs/by-name/li/lite/package.nix b/pkgs/by-name/li/lite/package.nix
index 21191c70baec..a32d3bdd3d24 100644
--- a/pkgs/by-name/li/lite/package.nix
+++ b/pkgs/by-name/li/lite/package.nix
@@ -62,7 +62,6 @@ stdenv.mkDerivation rec {
     description = "Lightweight text editor written in Lua";
     homepage = "https://github.com/rxi/lite";
     license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne ];
     platforms = platforms.unix;
     mainProgram = "lite";
   };
diff --git a/pkgs/by-name/me/metal-cli/package.nix b/pkgs/by-name/me/metal-cli/package.nix
index a8080e0219ca..b8589c546eb4 100644
--- a/pkgs/by-name/me/metal-cli/package.nix
+++ b/pkgs/by-name/me/metal-cli/package.nix
@@ -50,7 +50,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/equinix/metal-cli/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      Br1ght0ne
       teutat3s
     ];
     mainProgram = "metal";
diff --git a/pkgs/by-name/mo/monolith/package.nix b/pkgs/by-name/mo/monolith/package.nix
index 628467cb92f6..899a7e77cf57 100644
--- a/pkgs/by-name/mo/monolith/package.nix
+++ b/pkgs/by-name/mo/monolith/package.nix
@@ -42,6 +42,5 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/Y2Z/monolith";
     license = licenses.cc0;
     platforms = lib.platforms.unix;
-    maintainers = with maintainers; [ Br1ght0ne ];
   };
 }
diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 473c02637252..eb911d0f767b 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -162,7 +162,6 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     badPlatforms = [ lib.systems.inspect.patterns.isDarwin ];
     maintainers = with lib.maintainers; [
-      Br1ght0ne
       ymarkus
     ];
   };
diff --git a/pkgs/by-name/mu/muonlang/package.nix b/pkgs/by-name/mu/muonlang/package.nix
index 0141d6dcc764..51165756729e 100644
--- a/pkgs/by-name/mu/muonlang/package.nix
+++ b/pkgs/by-name/mu/muonlang/package.nix
@@ -33,7 +33,6 @@ stdenv.mkDerivation {
     description = "Modern low-level programming language";
     homepage = "https://github.com/nickmqb/muon";
     license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/ne/nebula/package.nix b/pkgs/by-name/ne/nebula/package.nix
index 602a71348a75..e77681ae5da6 100644
--- a/pkgs/by-name/ne/nebula/package.nix
+++ b/pkgs/by-name/ne/nebula/package.nix
@@ -78,7 +78,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/slackhq/nebula/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      Br1ght0ne
       numinit
     ];
   };
diff --git a/pkgs/by-name/ne/neo-cowsay/package.nix b/pkgs/by-name/ne/neo-cowsay/package.nix
index 8f3f556c877c..05af75036d41 100644
--- a/pkgs/by-name/ne/neo-cowsay/package.nix
+++ b/pkgs/by-name/ne/neo-cowsay/package.nix
@@ -33,7 +33,6 @@ buildGoModule rec {
       artistic1 # or
       gpl3
     ];
-    maintainers = with maintainers; [ Br1ght0ne ];
     mainProgram = "cowsay";
   };
 }
diff --git a/pkgs/by-name/nn/nnn/package.nix b/pkgs/by-name/nn/nnn/package.nix
index 74e828d06e08..409978c3830d 100644
--- a/pkgs/by-name/nn/nnn/package.nix
+++ b/pkgs/by-name/nn/nnn/package.nix
@@ -99,7 +99,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/jarun/nnn/blob/v${finalAttrs.version}/CHANGELOG";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ Br1ght0ne ];
     mainProgram = "nnn";
   };
 })
diff --git a/pkgs/by-name/on/onefetch/package.nix b/pkgs/by-name/on/onefetch/package.nix
index b661d83a551b..4a9bb6ffd4ff 100644
--- a/pkgs/by-name/on/onefetch/package.nix
+++ b/pkgs/by-name/on/onefetch/package.nix
@@ -70,7 +70,6 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/o2sh/onefetch/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      Br1ght0ne
       kloenk
     ];
     mainProgram = "onefetch";
diff --git a/pkgs/by-name/oq/oq/package.nix b/pkgs/by-name/oq/oq/package.nix
index a44e86fd5d28..b54098bb3428 100644
--- a/pkgs/by-name/oq/oq/package.nix
+++ b/pkgs/by-name/oq/oq/package.nix
@@ -42,7 +42,6 @@ crystal.buildCrystalPackage rec {
     mainProgram = "oq";
     homepage = "https://blacksmoke16.github.io/oq/";
     license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/by-name/ov/overcommit/package.nix b/pkgs/by-name/ov/overcommit/package.nix
index 8100ba20db42..3e9b9915bb16 100644
--- a/pkgs/by-name/ov/overcommit/package.nix
+++ b/pkgs/by-name/ov/overcommit/package.nix
@@ -34,7 +34,6 @@ bundlerApp {
     license = licenses.mit;
     mainProgram = "overcommit";
     maintainers = with maintainers; [
-      Br1ght0ne
       anthonyroussel
     ];
     platforms = platforms.unix;
diff --git a/pkgs/by-name/pg/pg_flame/package.nix b/pkgs/by-name/pg/pg_flame/package.nix
index 7781dfc31ea2..b5f32f7d0b8a 100644
--- a/pkgs/by-name/pg/pg_flame/package.nix
+++ b/pkgs/by-name/pg/pg_flame/package.nix
@@ -21,7 +21,6 @@ buildGoModule rec {
     description = "Flamegraph generator for Postgres EXPLAIN ANALYZE output";
     homepage = "https://github.com/mgartner/pg_flame";
     license = licenses.asl20;
-    maintainers = with maintainers; [ Br1ght0ne ];
     mainProgram = "pg_flame";
   };
 }
diff --git a/pkgs/by-name/po/polybar/package.nix b/pkgs/by-name/po/polybar/package.nix
index d6657073c5f8..baa382045aa8 100644
--- a/pkgs/by-name/po/polybar/package.nix
+++ b/pkgs/by-name/po/polybar/package.nix
@@ -116,7 +116,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.mit;
     maintainers = with maintainers; [
       afldcr
-      Br1ght0ne
       moni
     ];
     mainProgram = "polybar";
diff --git a/pkgs/by-name/pr/procs/package.nix b/pkgs/by-name/pr/procs/package.nix
index 190feb5513c3..8a1d42700356 100644
--- a/pkgs/by-name/pr/procs/package.nix
+++ b/pkgs/by-name/pr/procs/package.nix
@@ -43,7 +43,6 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/dalance/procs/raw/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      Br1ght0ne
       sciencentistguy
     ];
     mainProgram = "procs";
diff --git a/pkgs/by-name/ri/rink/package.nix b/pkgs/by-name/ri/rink/package.nix
index 7f6143f311c8..1a872ed47d2c 100644
--- a/pkgs/by-name/ri/rink/package.nix
+++ b/pkgs/by-name/ri/rink/package.nix
@@ -64,7 +64,6 @@ rustPlatform.buildRustPackage rec {
     ];
     maintainers = with maintainers; [
       sb0
-      Br1ght0ne
     ];
   };
 }
diff --git a/pkgs/by-name/rq/rq/package.nix b/pkgs/by-name/rq/rq/package.nix
index 47fa08a9fdb8..4d5c9323cfa6 100644
--- a/pkgs/by-name/rq/rq/package.nix
+++ b/pkgs/by-name/rq/rq/package.nix
@@ -47,6 +47,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "rq";
     homepage = "https://github.com/dflemstr/rq";
     license = with lib.licenses; [ asl20 ];
-    maintainers = with lib.maintainers; [ Br1ght0ne ];
   };
 })
diff --git a/pkgs/by-name/ru/run/package.nix b/pkgs/by-name/ru/run/package.nix
index 759f97102aca..438826b60a05 100644
--- a/pkgs/by-name/ru/run/package.nix
+++ b/pkgs/by-name/ru/run/package.nix
@@ -25,7 +25,6 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = with maintainers; [
       rawkode
-      Br1ght0ne
     ];
   };
 }
diff --git a/pkgs/by-name/ru/ruplacer/package.nix b/pkgs/by-name/ru/ruplacer/package.nix
index 6bfe29ef0827..796bd3a57cda 100644
--- a/pkgs/by-name/ru/ruplacer/package.nix
+++ b/pkgs/by-name/ru/ruplacer/package.nix
@@ -22,6 +22,5 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "ruplacer";
     homepage = "https://github.com/TankerHQ/ruplacer";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ Br1ght0ne ];
   };
 }
diff --git a/pkgs/by-name/rx/rx/package.nix b/pkgs/by-name/rx/rx/package.nix
index 23be134066d7..44ec141ac8c8 100644
--- a/pkgs/by-name/rx/rx/package.nix
+++ b/pkgs/by-name/rx/rx/package.nix
@@ -58,7 +58,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.gpl3;
     maintainers = with maintainers; [
       minijackson
-      Br1ght0ne
     ];
     platforms = [ "x86_64-linux" ];
   };
diff --git a/pkgs/by-name/sc/scc/package.nix b/pkgs/by-name/sc/scc/package.nix
index 2dedc510192b..2ff8e4b17d07 100644
--- a/pkgs/by-name/sc/scc/package.nix
+++ b/pkgs/by-name/sc/scc/package.nix
@@ -24,7 +24,6 @@ buildGoModule rec {
     description = "Very fast accurate code counter with complexity calculations and COCOMO estimates written in pure Go";
     maintainers = with maintainers; [
       sigma
-      Br1ght0ne
     ];
     license = with licenses; [
       mit
diff --git a/pkgs/by-name/sd/sd/package.nix b/pkgs/by-name/sd/sd/package.nix
index 0ce34e4b96bf..0285eb98ca95 100644
--- a/pkgs/by-name/sd/sd/package.nix
+++ b/pkgs/by-name/sd/sd/package.nix
@@ -34,7 +34,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       amar1729
-      Br1ght0ne
     ];
   };
 }
diff --git a/pkgs/by-name/so/sozu/package.nix b/pkgs/by-name/so/sozu/package.nix
index 5de6064251c7..df11de5af1e1 100644
--- a/pkgs/by-name/so/sozu/package.nix
+++ b/pkgs/by-name/so/sozu/package.nix
@@ -41,7 +41,6 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/sozu-proxy/sozu/releases/tag/${version}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
-      Br1ght0ne
       gaelreyrol
     ];
     mainProgram = "sozu";
diff --git a/pkgs/by-name/sp/spotifyd/package.nix b/pkgs/by-name/sp/spotifyd/package.nix
index 639c448b9a78..dc19c712d5bf 100644
--- a/pkgs/by-name/sp/spotifyd/package.nix
+++ b/pkgs/by-name/sp/spotifyd/package.nix
@@ -79,7 +79,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       anderslundstedt
-      Br1ght0ne
       getchoo
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
index 73acab70a14d..e03ae09a867d 100644
--- a/pkgs/by-name/st/starship/package.nix
+++ b/pkgs/by-name/st/starship/package.nix
@@ -63,7 +63,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [
       danth
-      Br1ght0ne
       Frostman
       da157
       sigmasquadron
diff --git a/pkgs/by-name/su/subfinder/package.nix b/pkgs/by-name/su/subfinder/package.nix
index dad6fc2dc603..f86702603d39 100644
--- a/pkgs/by-name/su/subfinder/package.nix
+++ b/pkgs/by-name/su/subfinder/package.nix
@@ -43,7 +43,6 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = with maintainers; [
       fpletz
-      Br1ght0ne
       Misaka13514
     ];
     mainProgram = "subfinder";
diff --git a/pkgs/by-name/te/termius/package.nix b/pkgs/by-name/te/termius/package.nix
index a53e2d224ef2..5ab08c77ef11 100644
--- a/pkgs/by-name/te/termius/package.nix
+++ b/pkgs/by-name/te/termius/package.nix
@@ -116,7 +116,6 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
     maintainers = with maintainers; [
-      Br1ght0ne
       th0rgal
       Rishik-Y
     ];
diff --git a/pkgs/by-name/th/thicket/package.nix b/pkgs/by-name/th/thicket/package.nix
index bef6bc28c2b5..85f5be3617fa 100644
--- a/pkgs/by-name/th/thicket/package.nix
+++ b/pkgs/by-name/th/thicket/package.nix
@@ -26,7 +26,6 @@ crystal.buildCrystalPackage rec {
     description = "Better one-line git log";
     homepage = "https://github.com/taylorthurlow/thicket";
     license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne ];
     mainProgram = "thicket";
   };
 }
diff --git a/pkgs/by-name/ti/tiny/package.nix b/pkgs/by-name/ti/tiny/package.nix
index 7afa3629b866..b799d6c24924 100644
--- a/pkgs/by-name/ti/tiny/package.nix
+++ b/pkgs/by-name/ti/tiny/package.nix
@@ -35,9 +35,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/osa1/tiny";
     changelog = "https://github.com/osa1/tiny/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      Br1ght0ne
-    ];
+    maintainers = [ ];
     mainProgram = "tiny";
   };
 }
diff --git a/pkgs/by-name/tm/tmatrix/package.nix b/pkgs/by-name/tm/tmatrix/package.nix
index 478f7222fbae..785ee27433ad 100644
--- a/pkgs/by-name/tm/tmatrix/package.nix
+++ b/pkgs/by-name/tm/tmatrix/package.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/M4444/TMatrix";
     license = licenses.gpl2;
     platforms = platforms.all;
-    maintainers = with maintainers; [ Br1ght0ne ];
     mainProgram = "tmatrix";
   };
 }
diff --git a/pkgs/by-name/tu/tuir/package.nix b/pkgs/by-name/tu/tuir/package.nix
index 3ff5f3874e50..57cfa5874d72 100644
--- a/pkgs/by-name/tu/tuir/package.nix
+++ b/pkgs/by-name/tu/tuir/package.nix
@@ -55,7 +55,6 @@ buildPythonApplication rec {
     homepage = "https://gitlab.com/Chocimier/tuir";
     license = licenses.mit;
     maintainers = with maintainers; [
-      Br1ght0ne
       matthiasbeyer
       brokenpip3
     ];
diff --git a/pkgs/by-name/tu/tunnelto/package.nix b/pkgs/by-name/tu/tunnelto/package.nix
index 17c39ca3ac3d..0ba494736559 100644
--- a/pkgs/by-name/tu/tunnelto/package.nix
+++ b/pkgs/by-name/tu/tunnelto/package.nix
@@ -27,6 +27,5 @@ rustPlatform.buildRustPackage {
     description = "Expose your local web server to the internet with a public URL";
     homepage = "https://tunnelto.dev";
     license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne ];
   };
 }
diff --git a/pkgs/by-name/ty/tydra/package.nix b/pkgs/by-name/ty/tydra/package.nix
index 7622ba0d9384..9abd872e1c9e 100644
--- a/pkgs/by-name/ty/tydra/package.nix
+++ b/pkgs/by-name/ty/tydra/package.nix
@@ -34,7 +34,6 @@ rustPlatform.buildRustPackage rec {
     description = "Shortcut menu-based task runner, inspired by Emacs Hydra";
     homepage = "https://github.com/Mange/tydra";
     license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne ];
     mainProgram = "tydra";
   };
 }
diff --git a/pkgs/by-name/vu/vultr-cli/package.nix b/pkgs/by-name/vu/vultr-cli/package.nix
index 3da9944e081f..204364e08894 100644
--- a/pkgs/by-name/vu/vultr-cli/package.nix
+++ b/pkgs/by-name/vu/vultr-cli/package.nix
@@ -38,7 +38,6 @@ buildGoModule rec {
     homepage = "https://github.com/vultr/vultr-cli";
     changelog = "https://github.com/vultr/vultr-cli/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ Br1ght0ne ];
     mainProgram = "vultr-cli";
   };
 }
diff --git a/pkgs/by-name/wa/wasmer/package.nix b/pkgs/by-name/wa/wasmer/package.nix
index ddde5f11434d..0c7f6ba76d4b 100644
--- a/pkgs/by-name/wa/wasmer/package.nix
+++ b/pkgs/by-name/wa/wasmer/package.nix
@@ -68,7 +68,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.mit;
     platforms = with lib.platforms; linux ++ darwin;
     maintainers = with lib.maintainers; [
-      Br1ght0ne
       shamilton
       nickcao
     ];
diff --git a/pkgs/by-name/we/websocat/package.nix b/pkgs/by-name/we/websocat/package.nix
index d980a053eb4a..8e9593f2c721 100644
--- a/pkgs/by-name/we/websocat/package.nix
+++ b/pkgs/by-name/we/websocat/package.nix
@@ -70,7 +70,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       thoughtpolice
-      Br1ght0ne
     ];
     mainProgram = "websocat";
   };
diff --git a/pkgs/by-name/wr/wrangler_1/package.nix b/pkgs/by-name/wr/wrangler_1/package.nix
index af2f11ec94d2..dc27c236ef19 100644
--- a/pkgs/by-name/wr/wrangler_1/package.nix
+++ b/pkgs/by-name/wr/wrangler_1/package.nix
@@ -45,6 +45,5 @@ rustPlatform.buildRustPackage rec {
       asl20 # or
       mit
     ];
-    maintainers = with maintainers; [ Br1ght0ne ];
   };
 }
diff --git a/pkgs/development/libraries/hyphen/default.nix b/pkgs/development/libraries/hyphen/default.nix
index 88fa4970da4c..d10016aef91c 100644
--- a/pkgs/development/libraries/hyphen/default.nix
+++ b/pkgs/development/libraries/hyphen/default.nix
@@ -50,6 +50,5 @@ stdenv.mkDerivation rec {
       lgpl21
       mpl11
     ];
-    maintainers = with maintainers; [ Br1ght0ne ];
   };
 }
diff --git a/pkgs/development/python-modules/ueberzug/default.nix b/pkgs/development/python-modules/ueberzug/default.nix
index b3fc0543c67f..2cf48e3b9b13 100644
--- a/pkgs/development/python-modules/ueberzug/default.nix
+++ b/pkgs/development/python-modules/ueberzug/default.nix
@@ -56,7 +56,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/ueber-devel/ueberzug/releases/tag/${version}";
     license = lib.licenses.gpl3Only;
     mainProgram = "ueberzug";
-    maintainers = with lib.maintainers; [ Br1ght0ne ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
index d1b5547e59ab..9ac5cf6df732 100644
--- a/pkgs/shells/nushell/default.nix
+++ b/pkgs/shells/nushell/default.nix
@@ -100,7 +100,6 @@ rustPlatform.buildRustPackage {
     homepage = "https://www.nushell.sh/";
     license = licenses.mit;
     maintainers = with maintainers; [
-      Br1ght0ne
       johntitor
       joaquintrinanes
       ryan4yin
diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
index ab2ad78f66f9..6cbac8c1fa93 100644
--- a/pkgs/tools/security/keybase/default.nix
+++ b/pkgs/tools/security/keybase/default.nix
@@ -47,7 +47,6 @@ buildGoModule rec {
       avaq
       np
       rvolosatovs
-      Br1ght0ne
       shofius
       ryand56
     ];
diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index 366dc2ac2aac..41093199dc83 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -142,7 +142,6 @@ stdenv.mkDerivation rec {
       rvolosatovs
       puffnfresh
       np
-      Br1ght0ne
       shofius
       ryand56
     ];
