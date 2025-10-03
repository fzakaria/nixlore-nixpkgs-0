From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] various: add myself to a few packages to start out with
Date: Fri, 03 Oct 2025 18:00:18 +0000
Message-ID: <448293.patch.e75f697ae377@nixpkgs.nixlore.dev>
In-Reply-To: <448293@nixpkgs.nixlore.dev>
References: <448293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448293/commits/e75f697ae3771f1c40b5b5f71727dc46225fe0c3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bundler/package.nix    | 5 ++++-
 pkgs/by-name/fe/fetchit/package.nix    | 2 +-
 pkgs/by-name/fl/fluidsynth/package.nix | 5 ++++-
 pkgs/by-name/on/onedrive/package.nix   | 1 +
 pkgs/by-name/si/simplenes/package.nix  | 2 +-
 5 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bu/bundler/package.nix b/pkgs/by-name/bu/bundler/package.nix
index e1e5c1fdbc36..1b6ac8a1cff1 100644
--- a/pkgs/by-name/bu/bundler/package.nix
+++ b/pkgs/by-name/bu/bundler/package.nix
@@ -37,7 +37,10 @@ buildRubyGem rec {
     homepage = "https://bundler.io";
     changelog = "https://github.com/rubygems/rubygems/blob/bundler-v${version}/bundler/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ anthonyroussel ];
+    maintainers = with lib.maintainers; [
+      anthonyroussel
+      guylamar2006
+    ];
     mainProgram = "bundler";
   };
 }
diff --git a/pkgs/by-name/fe/fetchit/package.nix b/pkgs/by-name/fe/fetchit/package.nix
index 04842d497869..752acf9cc877 100644
--- a/pkgs/by-name/fe/fetchit/package.nix
+++ b/pkgs/by-name/fe/fetchit/package.nix
@@ -81,7 +81,7 @@ buildGoModule rec {
     homepage = "https://fetchit.readthedocs.io";
     changelog = "https://github.com/containers/fetchit/releases/tag/${src.rev}";
     license = licenses.agpl3Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ guylamar2006 ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/fl/fluidsynth/package.nix b/pkgs/by-name/fl/fluidsynth/package.nix
index 2e146cd53ad8..cde0b245e18d 100644
--- a/pkgs/by-name/fl/fluidsynth/package.nix
+++ b/pkgs/by-name/fl/fluidsynth/package.nix
@@ -53,7 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Real-time software synthesizer based on the SoundFont 2 specifications";
     homepage = "https://www.fluidsynth.org";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = with lib.maintainers; [
+      lovek323
+      guylamar2006
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "fluidsynth";
   };
diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
index 312f23b3eebe..64a0077d23b1 100644
--- a/pkgs/by-name/on/onedrive/package.nix
+++ b/pkgs/by-name/on/onedrive/package.nix
@@ -89,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       peterhoeg
       bertof
+      guylamar2006
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/si/simplenes/package.nix b/pkgs/by-name/si/simplenes/package.nix
index 6a58fa8619d9..74ee84a47edd 100644
--- a/pkgs/by-name/si/simplenes/package.nix
+++ b/pkgs/by-name/si/simplenes/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/amhndu/SimpleNES";
     description = "NES emulator written in C++";
     license = lib.licenses.gpl3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ guylamar2006 ];
     platforms = lib.platforms.linux;
     mainProgram = "SimpleNES";
   };
