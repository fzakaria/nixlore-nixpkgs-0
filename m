From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alcom: 1.1.9 -> 1.1.10
Date: Sun, 29 Nov 2026 00:11:06 +0000
Message-ID: <594800.patch.d56f7479b1d8@nixpkgs.nixlore.dev>
In-Reply-To: <594800@nixpkgs.nixlore.dev>
References: <594800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594800/commits/d56f7479b1d83fcd13975c29bfb790daf4068039
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit a3bd5255b2384b050f5fae489518cf29774219e5)
---
 pkgs/by-name/al/alcom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
index ad33b614cac1..6b90c2cc3110 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -22,12 +22,12 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "alcom";
-  version = "1.1.9";
+  version = "1.1.10";
   src = fetchFromGitHub {
     owner = "vrc-get";
     repo = "vrc-get";
     tag = "gui-v${finalAttrs.version}";
-    hash = "sha256-90FLIJDawG9KoVgk6jxrvwjnue7OJYAxMLLmNhsWlto=";
+    hash = "sha256-qC9kCIIdXq9KmwBQyxSBg7jJ+37Oy4x9n7nGkd2zKNQ=";
   };
 
   nativeBuildInputs = [
@@ -50,7 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  cargoHash = "sha256-h+tblYrLpuUwDDZV2rS3h9q2UuZtZ/5/S2rh4BzFnHg=";
+  cargoHash = "sha256-i8pdbdnovEUILiD2bG15UjlOngSxlMEMCx6W6J1ExP0=";
   buildFeatures = [ "no-self-updater" ];
   buildAndTestSubdir = subdir;
 
