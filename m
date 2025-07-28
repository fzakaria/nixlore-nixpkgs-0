From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hf-xet: 1.1.5 -> 1.1.6-dev0
Date: Mon, 28 Jul 2025 23:03:41 +0000
Message-ID: <429213.patch.a054293d08c8@nixpkgs.nixlore.dev>
In-Reply-To: <429213@nixpkgs.nixlore.dev>
References: <429213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429213/commits/a054293d08c8b13949ac85bc5d2a0fa0a53fdc18
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/xet-core/compare/refs/tags/v1.1.5...refs/tags/v1.1.6-dev0

Changelog: https://github.com/huggingface/xet-core/releases/tag/v1.1.6-dev0
---
 pkgs/development/python-modules/hf-xet/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hf-xet/default.nix b/pkgs/development/python-modules/hf-xet/default.nix
index 7fd58719000a..f718da5658e3 100644
--- a/pkgs/development/python-modules/hf-xet/default.nix
+++ b/pkgs/development/python-modules/hf-xet/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "hf-xet";
-  version = "1.1.5";
+  version = "1.1.6-dev0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "xet-core";
     tag = "v${version}";
-    hash = "sha256-udjZcXTH+Mc4Gvj6bSPv1xi4MyXrLeCYav+7CzKWyhY=";
+    hash = "sha256-wrWpV+3T3ZKdyoD2aJKKdKrufCA4LhJtWV2e/2+f6mQ=";
   };
 
   sourceRoot = "${src.name}/hf_xet";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
       src
       sourceRoot
       ;
-    hash = "sha256-PTzYubJHFvhq6T3314R4aqBAJlwehOqF7SbpLu4Jo6E=";
+    hash = "sha256-qlPM9oZw6QroTiO6HaKzteLla02TRdr0FaNA1h69JUA=";
   };
 
   nativeBuildInputs = [
