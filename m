From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.griffecli: 2.0.2 -> 2.1.0
Date: Tue, 23 Jun 2026 19:46:07 +0000
Message-ID: <534722.patch.5b7a134a1c72@nixpkgs.nixlore.dev>
In-Reply-To: <534722@nixpkgs.nixlore.dev>
References: <534722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534722/commits/5b7a134a1c72072c989660d41ac84fd7912837df
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mkdocstrings/griffe/compare/2.0.2...2.1.0

Changelog: https://github.com/mkdocstrings/griffe/releases/tag/2.1.0
---
 pkgs/development/python-modules/griffecli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/griffecli/default.nix b/pkgs/development/python-modules/griffecli/default.nix
index 26ac64300076..735f3ea4daa1 100644
--- a/pkgs/development/python-modules/griffecli/default.nix
+++ b/pkgs/development/python-modules/griffecli/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "griffecli";
-  version = "2.0.2";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mkdocstrings";
     repo = "griffe";
     tag = finalAttrs.version;
-    hash = "sha256-Fxa9lrBVQ/enVLiU7hUc0d5x9ItI19EGnbxa7MX6Plc=";
+    hash = "sha256-hNKL86LSE9PwIofxt2t5PrlThiX7hTgYADK2HDVhNjk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/griffecli";
