From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless-ngx: 3.1.1 -> 3.1.3
Date: Fri, 04 Sep 2026 16:45:33 +0000
Message-ID: <559956.patch.9c242d8db28d@nixpkgs.nixlore.dev>
In-Reply-To: <559956@nixpkgs.nixlore.dev>
References: <559956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559956/commits/9c242d8db28dac072674a8556b19431c718a1c74
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/paperless-ngx/paperless-ngx/compare/v3.1.1...v3.1.3

Changelog: https://github.com/paperless-ngx/paperless-ngx/releases/tag/v3.1.2
Changelog: https://github.com/paperless-ngx/paperless-ngx/releases/tag/v3.1.3
---
 pkgs/by-name/pa/paperless-ngx/frontend.nix | 2 +-
 pkgs/by-name/pa/paperless-ngx/package.nix  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/frontend.nix b/pkgs/by-name/pa/paperless-ngx/frontend.nix
index 2c947d46a7de..0afd491d0625 100644
--- a/pkgs/by-name/pa/paperless-ngx/frontend.nix
+++ b/pkgs/by-name/pa/paperless-ngx/frontend.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit pnpm;
     inherit (finalAttrs) pname version src;
     fetcherVersion = 4;
-    hash = "sha256-14RMkwDGsFLBIUd7ZW0HI9mM5VunZi1n2P+JBU3oZXY=";
+    hash = "sha256-YYj6ZywzdQRyrCfTThbJz6gFiaiuYvXUzEpxvXT6zho=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 22552fd10ac0..c7c61af3083a 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -70,14 +70,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "paperless-ngx";
-  version = "3.1.1";
+  version = "3.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "paperless-ngx";
     repo = "paperless-ngx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IOGwlATlS4T90dXufxkwI/MJGFGLXmlbqNB/OJbPLrY=";
+    hash = "sha256-iTNl+TGs9NbbPl1Z+Y7z5DaBIv//Fcq21A9zhkmqIuw=";
   };
 
   postPatch = ''
