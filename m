From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meson: 1.10.2 -> 1.11.1
Date: Fri, 19 Jun 2026 20:48:56 +0000
Message-ID: <533422.patch.1bd535449c99@nixpkgs.nixlore.dev>
In-Reply-To: <533422@nixpkgs.nixlore.dev>
References: <533422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533422/commits/1bd535449c9953bd5fcbf545a5a76e2c0dd3b394
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mesonbuild/meson/compare/1.10.2...1.11.1

Changelog: https://github.com/mesonbuild/meson/blob/master/docs/markdown/Release-notes-for-1.11.0.md
---
 pkgs/by-name/me/meson/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 4f48831753c4..fe05ceeb45dc 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -16,14 +16,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "meson";
-  version = "1.10.2";
+  version = "1.11.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "mesonbuild";
     repo = "meson";
     tag = version;
-    hash = "sha256-3Zeavn6aW6920gM7yE73Ms1RPCP2GjX9IUL9YGmISfY=";
+    hash = "sha256-xEVD0J2zQxyjRTXwwEZ8we10yJfUdo8vdNK3apSp+eE=";
   };
 
   patches = [
@@ -176,6 +176,7 @@ python3.pkgs.buildPythonApplication rec {
 
   meta = {
     homepage = "https://mesonbuild.com";
+    changelog = "https://github.com/mesonbuild/meson/blob/master/docs/markdown/Release-notes-for-${lib.versions.majorMinor version}.0.md";
     description = "Open source, fast and friendly build system made in Python";
     mainProgram = "meson";
     longDescription = ''
