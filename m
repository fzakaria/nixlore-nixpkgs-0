From: "Nikhil Singh" <nikhil@semi.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: rename niksingh710 to semi710
Date: Wed, 17 Jun 2026 07:28:05 +0000
Message-ID: <532562.patch.37705ced9d9f@nixpkgs.nixlore.dev>
In-Reply-To: <532562@nixpkgs.nixlore.dev>
References: <532562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532562/commits/37705ced9d9fdfdd84f4e8fa60e7dd6078768f68
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         | 12 ++++++------
 pkgs/by-name/ch/choose-gui/package.nix  |  2 +-
 pkgs/by-name/fz/fzf-preview/package.nix |  6 +++---
 pkgs/misc/tmux-plugins/default.nix      |  6 +++---
 4 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 61211f99f36c..454cb3da93aa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19830,12 +19830,6 @@
     githubId = 70602908;
     github = "nikolaizombie1";
   };
-  niksingh710 = {
-    email = "nik.singh710@gmail.com";
-    name = "Nikhil Singh";
-    github = "niksingh710";
-    githubId = 60490474;
-  };
   nikstur = {
     email = "nikstur@outlook.com";
     name = "nikstur";
@@ -25008,6 +25002,12 @@
     githubId = 33031;
     name = "Greg Pfeil";
   };
+  semi710 = {
+    email = "nik.singh710@gmail.com";
+    name = "Nikhil Singh";
+    github = "semi710";
+    githubId = 60490474;
+  };
   sempiternal-aurora = {
     email = "myrialsarvay@gmail.com";
     github = "sempiternal-aurora";
diff --git a/pkgs/by-name/ch/choose-gui/package.nix b/pkgs/by-name/ch/choose-gui/package.nix
index 7a36bdfd60f8..63bb12ed9baa 100644
--- a/pkgs/by-name/ch/choose-gui/package.nix
+++ b/pkgs/by-name/ch/choose-gui/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/chipsenkbeil/choose/blob/${version}/CHANGELOG.md";
     maintainers = with lib.maintainers; [
       heywoodlh
-      niksingh710
+      semi710
     ];
     mainProgram = "choose";
   };
diff --git a/pkgs/by-name/fz/fzf-preview/package.nix b/pkgs/by-name/fz/fzf-preview/package.nix
index a055104b3779..fd874ef3e364 100644
--- a/pkgs/by-name/fz/fzf-preview/package.nix
+++ b/pkgs/by-name/fz/fzf-preview/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
   version = "0-unstable-2026-02-22";
 
   src = fetchFromGitHub {
-    owner = "niksingh710";
+    owner = "semi710";
     repo = "fzf-preview";
     rev = "5e5a5a5c4258fa86300cb56224e31416ff7401b5";
     hash = "sha256-ZjBoTsZ2ymfhmUbMpMWT1MB20kLf0BILnCDu75F6WEQ=";
@@ -79,10 +79,10 @@ stdenv.mkDerivation {
       be simple, fast, and highly compatible, making it a useful tool for anyone
       leveraging fzf for file navigation or search.
     '';
-    homepage = "https://github.com/niksingh710/fzf-preview";
+    homepage = "https://github.com/semi710/fzf-preview";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      niksingh710
+      semi710
     ];
     mainProgram = "fzf-preview";
     platforms = lib.platforms.unix;
diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index a597cea10f5d..53d45a00b92c 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -521,7 +521,7 @@ in
     rtpFilePath = "minimal.tmux";
     version = "0-unstable-2025-06-04";
     src = fetchFromGitHub {
-      owner = "niksingh710";
+      owner = "semi710";
       repo = "minimal-tmux-status";
       rev = "de2bb049a743e0f05c08531a0461f7f81da0fc72";
       hash = "sha256-0gXtFVan+Urb79AjFOjHdjl3Q73m8M3wFSo3ZhjxcBA=";
@@ -534,10 +534,10 @@ in
         quickly identify the prefix state. Designed to be minimal in appearance and dependencies, it is ideal for users
         who want essential information without clutter.
       '';
-      homepage = "https://github.com/niksingh710/minimal-tmux-status.git";
+      homepage = "https://github.com/semi710/minimal-tmux-status.git";
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
-        niksingh710
+        semi710
       ];
       platforms = lib.platforms.unix;
     };
