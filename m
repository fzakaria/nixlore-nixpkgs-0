From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] iotas: 2026.7 -> 2026.8
Date: Thu, 01 Oct 2026 19:46:44 +0000
Message-ID: <569148.patch.5257026d3c1c@nixpkgs.nixlore.dev>
In-Reply-To: <569148@nixpkgs.nixlore.dev>
References: <569148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569148/commits/5257026d3c1cdcebf7546117663978ba37f3e403
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/World/iotas/-/blob/2026.8/CHANGELOG.md

diff: https://gitlab.gnome.org/World/iotas/-/compare/2026.7...2026.8
---
 pkgs/by-name/io/iotas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/io/iotas/package.nix b/pkgs/by-name/io/iotas/package.nix
index 396abecc378d..55ecc2ce05f5 100644
--- a/pkgs/by-name/io/iotas/package.nix
+++ b/pkgs/by-name/io/iotas/package.nix
@@ -21,7 +21,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "iotas";
-  version = "2026.7";
+  version = "2026.8";
   pyproject = false;
 
   src = fetchFromGitLab {
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "World";
     repo = "iotas";
     tag = finalAttrs.version;
-    hash = "sha256-qJI1C5G8DGdIOHXVPiky7JK+Re+0WY18c868LY8/h4k=";
+    hash = "sha256-qzJvo2Qi85thuzs1rbdFwAJ7VvJEN8H0lcFMro/mRI4=";
   };
 
   nativeBuildInputs = [
