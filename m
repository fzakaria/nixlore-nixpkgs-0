From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.model-bakery: 1.24.0 -> 1.24.2
Date: Fri, 23 Oct 2026 20:25:38 +0000
Message-ID: <578032.patch.3f4ed1aef5b4@nixpkgs.nixlore.dev>
In-Reply-To: <578032@nixpkgs.nixlore.dev>
References: <578032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578032/commits/3f4ed1aef5b406432aa12e152078fe2009dce144
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/model-bakers/model_bakery/blob/1.24.2/CHANGELOG.md
---
 pkgs/development/python-modules/model-bakery/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/model-bakery/default.nix b/pkgs/development/python-modules/model-bakery/default.nix
index fcaaa9b4a9c6..3c7ef5102dd3 100644
--- a/pkgs/development/python-modules/model-bakery/default.nix
+++ b/pkgs/development/python-modules/model-bakery/default.nix
@@ -10,19 +10,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "model-bakery";
-  version = "1.24.0";
+  version = "1.24.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "model-bakers";
     repo = "model_bakery";
     tag = finalAttrs.version;
-    hash = "sha256-B8f5AznoMGrJou+hvpY1CMhlIbnNbqlK811QnX2Kg9M=";
+    hash = "sha256-fuT9OGdgpIPtqVhx5aMqapEGWL357O4ufIS9ciuKYJE=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.26,<0.12.0" "uv_build"
+      --replace-fail "uv_build>=0.9.26,<0.13.0" "uv_build"
   '';
 
   build-system = [ uv-build ];
