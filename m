From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] packaged sglauncher (simple gtk launcher
Date: Wed, 15 Oct 2025 13:18:45 +0000
Message-ID: <452256.patch.ae7662c449a4@nixpkgs.nixlore.dev>
In-Reply-To: <452256@nixpkgs.nixlore.dev>
References: <452256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452256/commits/ae7662c449a45c6784c59331721d5e770e6e52a6
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sgde/default.nix            | 2 +-
 pkgs/by-name/sg/sgde/sglauncher/package.nix | 6 ------
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/sg/sgde/default.nix b/pkgs/by-name/sg/sgde/default.nix
index e1a5e733ffd6..da8807f4598c 100644
--- a/pkgs/by-name/sg/sgde/default.nix
+++ b/pkgs/by-name/sg/sgde/default.nix
@@ -1,5 +1,5 @@
 let
-  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.05";
+  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixpkgs-unstable";
   pkgs = import nixpkgs { config = {}; overlays = []; };
 in
 {
diff --git a/pkgs/by-name/sg/sgde/sglauncher/package.nix b/pkgs/by-name/sg/sgde/sglauncher/package.nix
index 5d5a002eb3cf..5065a322406a 100644
--- a/pkgs/by-name/sg/sgde/sglauncher/package.nix
+++ b/pkgs/by-name/sg/sgde/sglauncher/package.nix
@@ -1,11 +1,5 @@
 { stdenv, fetchgit, pkgs, }:
 
-let
-  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.05";
-
-  pkgs = import nixpkgs { config = {}; overlays = []; };
-in
-
 stdenv.mkDerivation {
   pname = "sglauncher";
   version = "1.0";
