From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-material: 9.7.6 -> 9.7.7
Date: Sun, 13 Sep 2026 18:41:01 +0000
Message-ID: <562976.patch.d7553189a15e@nixpkgs.nixlore.dev>
In-Reply-To: <562976@nixpkgs.nixlore.dev>
References: <562976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562976/commits/d7553189a15e31104731f49869f4e6660e463499
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release fixes CVE-2026-73295.

https://redirect.github.com/squidfunk/mkdocs-material/releases/tag/9.7.7

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
(cherry picked from commit 915103b1a9877c89de7ab8665f4d7863591f560e)
---
 pkgs/development/python-modules/mkdocs-material/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-material/default.nix b/pkgs/development/python-modules/mkdocs-material/default.nix
index 2b897af4e698..40d1699a70fb 100644
--- a/pkgs/development/python-modules/mkdocs-material/default.nix
+++ b/pkgs/development/python-modules/mkdocs-material/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mkdocs-material";
-  version = "9.7.6";
+  version = "9.7.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "squidfunk";
     repo = "mkdocs-material";
     tag = finalAttrs.version;
-    hash = "sha256-qQtVnWNSh7rJhVyufkebEq6n4lpBI3tZxHRT07AIZFA=";
+    hash = "sha256-cos0IwQiiDJyodjhHOOpmE1UemsChfLMigRswpqrIA0=";
   };
 
   build-system = [
