From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop ccellado
Date: Sun, 12 Jul 2026 06:08:42 +0000
Message-ID: <540964.patch.b91d75585b61@nixpkgs.nixlore.dev>
In-Reply-To: <540964@nixpkgs.nixlore.dev>
References: <540964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540964/commits/b91d75585b61cd41f863bbca8121df8b3f955f27
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no activity in Nixpkgs since early 2024
---
 maintainers/maintainer-list.nix                    | 6 ------
 pkgs/by-name/gl/glpaper/package.nix                | 2 +-
 pkgs/by-name/ya/yams/package.nix                   | 2 +-
 pkgs/development/python-modules/pyvips/default.nix | 1 -
 4 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 94c94c3d8c3a..ceda7a6281b3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4719,12 +4719,6 @@
     githubId = 52760912;
     name = "Cameron Brown";
   };
-  ccellado = {
-    email = "annplague@gmail.com";
-    github = "ccellado";
-    githubId = 44584960;
-    name = "Denis Khalmatov";
-  };
   ccicnce113424 = {
     email = "ccicnce113424@gmail.com";
     matrix = "@ccicnce113424:matrix.org";
diff --git a/pkgs/by-name/gl/glpaper/package.nix b/pkgs/by-name/gl/glpaper/package.nix
index 144654c14ce1..7bb9373346c5 100644
--- a/pkgs/by-name/gl/glpaper/package.nix
+++ b/pkgs/by-name/gl/glpaper/package.nix
@@ -42,6 +42,6 @@ stdenv.mkDerivation {
     homepage = "https://hg.sr.ht/~scoopta/glpaper";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ ccellado ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ya/yams/package.nix b/pkgs/by-name/ya/yams/package.nix
index 4cb3a31b01b8..365e6a195c3b 100644
--- a/pkgs/by-name/ya/yams/package.nix
+++ b/pkgs/by-name/ya/yams/package.nix
@@ -35,6 +35,6 @@ python3Packages.buildPythonPackage rec {
     description = "Last.FM scrobbler for MPD";
     mainProgram = "yams";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ccellado ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyvips/default.nix b/pkgs/development/python-modules/pyvips/default.nix
index 182a63c91648..05bafe72ba92 100644
--- a/pkgs/development/python-modules/pyvips/default.nix
+++ b/pkgs/development/python-modules/pyvips/default.nix
@@ -72,7 +72,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/libvips/pyvips/blob/v${version}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      ccellado
       anthonyroussel
     ];
   };
