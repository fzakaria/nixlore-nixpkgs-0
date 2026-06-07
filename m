From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove maintainers with deleted GitHub accounts
Date: Sun, 07 Jun 2026 16:51:17 +0000
Message-ID: <529195.patch.79abb5fdca91@nixpkgs.nixlore.dev>
In-Reply-To: <529195@nixpkgs.nixlore.dev>
References: <529195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529195/commits/79abb5fdca913d2e57891f647d83dc3f00c9e369
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 34 -------------------
 pkgs/applications/misc/xppen/generic.nix      |  1 -
 pkgs/by-name/do/dosbox-staging/package.nix    |  1 -
 pkgs/by-name/sy/syncrclone/package.nix        |  2 +-
 pkgs/by-name/tr/tradingview/package.nix       |  2 +-
 pkgs/by-name/vi/vim-startuptime/package.nix   |  2 +-
 .../wh/whatsapp-chat-exporter/package.nix     |  1 -
 pkgs/by-name/xe/xephem/package.nix            |  2 +-
 .../python-modules/vpk/default.nix            |  2 +-
 9 files changed, 5 insertions(+), 42 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 22ca6a638631..928705cc793a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -329,12 +329,6 @@
     githubId = 381298;
     name = "9R";
   };
-  _9yokuro = {
-    email = "xzstd099@protonmail.com";
-    github = "9yokuro";
-    githubId = 119095935;
-    name = "9yokuro";
-  };
   a-camarillo = {
     name = "Anthony Camarillo";
     email = "anthony.camarillo.96@gmail.com";
@@ -8356,11 +8350,6 @@
     githubId = 16175276;
     keys = [ { fingerprint = "E4CE B0F0 B2EC 09A3 9678  F294 CC7A 7E3C 6CF3 1343"; } ];
   };
-  EstebanMacanek = {
-    name = "Esteban Macanek";
-    github = "EstebanMacanek";
-    githubId = 75503218;
-  };
   esteve = {
     name = "Esteve Fernandez";
     email = "nixpkgs@nara.ac";
@@ -13422,12 +13411,6 @@
     github = "joshprk";
     githubId = 123624726;
   };
-  joshuafern = {
-    name = "Joshua Fern";
-    email = "joshuafern@protonmail.com";
-    github = "JoshuaFern";
-    githubId = 4300747;
-  };
   joshvanl = {
     email = " me@joshvanl.dev ";
     github = "JoshVanL";
@@ -19208,12 +19191,6 @@
     name = "Nasir Hussain";
     keys = [ { fingerprint = "7A10 AB8E 0BEC 566B 090C  9BE3 D812 6E55 9CE7 C35D"; } ];
   };
-  nasrally = {
-    email = "suffer.ring@ya.ru";
-    github = "nasrally";
-    githubId = 50599445;
-    name = "Nikita Grishko";
-  };
   nat-418 = {
     github = "nat-418";
     githubId = 93013864;
@@ -22282,12 +22259,6 @@
     githubId = 6314611;
     keys = [ { fingerprint = "EEC7 53FC EAAA FD9E 4DC0  9BB5 CAEB 4185 C226 D76B"; } ];
   };
-  prominentretail = {
-    email = "me@jakepark.me";
-    github = "ProminentRetail";
-    githubId = 94048404;
-    name = "Jake Park";
-  };
   proofconstruction = {
     email = "source@proof.construction";
     github = "proofconstruction";
@@ -22736,11 +22707,6 @@
     matrix = "@qyriad:katesiria.org";
     name = "Qyriad";
   };
-  qzylinra = {
-    github = "qzylinra";
-    githubId = 225773816;
-    name = "qzylinra";
-  };
   r-aizawa = {
     github = "Xantibody";
     githubId = 109563705;
diff --git a/pkgs/applications/misc/xppen/generic.nix b/pkgs/applications/misc/xppen/generic.nix
index a48a20b2ef4c..8dd7b39b14fe 100644
--- a/pkgs/applications/misc/xppen/generic.nix
+++ b/pkgs/applications/misc/xppen/generic.nix
@@ -63,7 +63,6 @@ stdenv.mkDerivation {
     mainProgram = "PenTablet";
     maintainers = with lib.maintainers; [
       gepbird
-      nasrally
     ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
index 44db68ed9cb7..9fe868545a09 100644
--- a/pkgs/by-name/do/dosbox-staging/package.nix
+++ b/pkgs/by-name/do/dosbox-staging/package.nix
@@ -125,7 +125,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      joshuafern
       Zaechus
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/sy/syncrclone/package.nix b/pkgs/by-name/sy/syncrclone/package.nix
index e7408a6c30ed..25438cf9aeae 100644
--- a/pkgs/by-name/sy/syncrclone/package.nix
+++ b/pkgs/by-name/sy/syncrclone/package.nix
@@ -28,7 +28,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/Jwink3101/syncrclone/blob/${finalAttrs.src.rev}/docs/changelog.md";
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ prominentretail ];
+    maintainers = [ ];
     mainProgram = "syncrclone";
   };
 })
diff --git a/pkgs/by-name/tr/tradingview/package.nix b/pkgs/by-name/tr/tradingview/package.nix
index 1963260b1c63..654d37ab94dc 100644
--- a/pkgs/by-name/tr/tradingview/package.nix
+++ b/pkgs/by-name/tr/tradingview/package.nix
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://www.tradingview.com/support/solutions/43000673888/";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ prominentretail ];
+    maintainers = [ ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "tradingview";
   };
diff --git a/pkgs/by-name/vi/vim-startuptime/package.nix b/pkgs/by-name/vi/vim-startuptime/package.nix
index 7cfd276de190..f47e236fcb1b 100644
--- a/pkgs/by-name/vi/vim-startuptime/package.nix
+++ b/pkgs/by-name/vi/vim-startuptime/package.nix
@@ -31,7 +31,7 @@ buildGoModule (finalAttrs: {
   meta = {
     homepage = "https://github.com/rhysd/vim-startuptime";
     description = "Small Go program for better `vim --startuptime` alternative";
-    maintainers = with lib.maintainers; [ _9yokuro ];
+    maintainers = [ ];
     license = lib.licenses.mit;
     mainProgram = "vim-startuptime";
   };
diff --git a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
index 18c19acc20ed..6ee2a617c167 100644
--- a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
+++ b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
@@ -42,7 +42,6 @@ python3Packages.buildPythonApplication {
     mainProgram = "wtsexporter";
     maintainers = with lib.maintainers; [
       bbenno
-      EstebanMacanek
     ];
   };
 }
diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
index d6d23a276c21..252e4c369277 100644
--- a/pkgs/by-name/xe/xephem/package.nix
+++ b/pkgs/by-name/xe/xephem/package.nix
@@ -106,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "xephem";
     homepage = "https://xephem.github.io/XEphem/Site/xephem.html";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ EstebanMacanek ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/development/python-modules/vpk/default.nix b/pkgs/development/python-modules/vpk/default.nix
index 0b8fdbecb630..9891a3aca8f8 100644
--- a/pkgs/development/python-modules/vpk/default.nix
+++ b/pkgs/development/python-modules/vpk/default.nix
@@ -24,6 +24,6 @@ buildPythonPackage rec {
     mainProgram = "vpk";
     homepage = "https://github.com/ValvePython/vpk";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ joshuafern ];
+    maintainers = [ ];
   };
 }
