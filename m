From: "Flickmin" <me@flckmn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djlint: 1.36.4 -> 1.43.1 https://github.com/djlint/djLint/releases/tag/v1.43.1 This also changes the license field to match the projects pyproject.toml file
Date: Fri, 31 Jul 2026 18:40:32 +0000
Message-ID: <547866.patch.75d6ee11aa12@nixpkgs.nixlore.dev>
In-Reply-To: <547866@nixpkgs.nixlore.dev>
References: <547866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547866/commits/75d6ee11aa12cc4304d5c6f994a171f412866b5f
X-GitHub-Login: Flickmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djlint/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dj/djlint/package.nix b/pkgs/by-name/dj/djlint/package.nix
index f3d76c74eeae..0ed3569704ba 100644
--- a/pkgs/by-name/dj/djlint/package.nix
+++ b/pkgs/by-name/dj/djlint/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "djlint";
-  version = "1.36.4";
+  version = "1.43.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "djlint";
     repo = "djlint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1DXBDVe8Ae8joJOYwwlBZB8MVubDPVhh+TiJBpL2u2M=";
+    hash = "sha256-Pw6EIlRJsHK5B1+WD59HzU2Fi6VzPmFXBauypqUwD+I=";
   };
 
   build-system = with python3.pkgs; [
@@ -27,7 +27,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   dependencies = with python3.pkgs; [
     click
-    colorama
     cssbeautifier
     jsbeautifier
     json5
@@ -35,7 +34,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pyyaml
     regex
     tomli
-    tqdm
   ];
 
   pythonImportsCheck = [ "djlint" ];
@@ -44,7 +42,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     description = "HTML Template Linter and Formatter. Django - Jinja - Nunjucks - Handlebars - GoLang";
     mainProgram = "djlint";
     homepage = "https://github.com/djlint/djLint";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.gpl3Plus;
     changelog = "https://github.com/djlint/djLint/blob/v${finalAttrs.version}/CHANGELOG.md";
     maintainers = with lib.maintainers; [ traxys ];
   };
