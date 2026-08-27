From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.scipy-stubs: 1.17.0.1 -> 1.18.1.0
Date: Thu, 27 Aug 2026 04:15:09 +0000
Message-ID: <556908.patch.df9ae0ffe4ee@nixpkgs.nixlore.dev>
In-Reply-To: <556908@nixpkgs.nixlore.dev>
References: <556908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556908/commits/df9ae0ffe4ee9c6be0d9826f79b6bf5cdad3aec4
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scipy/scipy-stubs/compare/v1.17.0.1...v1.18.1.0
---
 pkgs/development/python-modules/scipy-stubs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/scipy-stubs/default.nix b/pkgs/development/python-modules/scipy-stubs/default.nix
index 5a82d26093fe..ad1f1c932c0e 100644
--- a/pkgs/development/python-modules/scipy-stubs/default.nix
+++ b/pkgs/development/python-modules/scipy-stubs/default.nix
@@ -8,19 +8,19 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "scipy-stubs";
-  version = "1.17.0.1";
+  version = "1.18.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scipy";
     repo = "scipy-stubs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wzXRnTaSYOePt3XvZ/OeBOQCKObuCL1rWrVDo73yM1I=";
+    hash = "sha256-manM9kHSk7+iSytce0ZEwE2oN4KJYsc1JVh/1CPHNHI=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.25,<0.10.0" "uv_build"
+      --replace-fail "uv_build>=0.12.5,<0.13" "uv_build"
   '';
 
   build-system = [
