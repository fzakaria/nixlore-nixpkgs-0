From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.transformers: 5.5.4 -> 5.14.1
Date: Wed, 06 May 2026 11:10:03 +0000
Message-ID: <517274.patch.276207e415ce@nixpkgs.nixlore.dev>
In-Reply-To: <517274@nixpkgs.nixlore.dev>
References: <517274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517274/commits/276207e415ce9da4a5b94d2cdd95aede2af4ff42
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/transformers/compare/v5.5.4...v5.14.1

Changelog: https://github.com/huggingface/transformers/releases/tag/v5.14.1
---
 pkgs/development/python-modules/transformers/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
index f10f55689c3d..5b3a43e5d4ba 100644
--- a/pkgs/development/python-modules/transformers/default.nix
+++ b/pkgs/development/python-modules/transformers/default.nix
@@ -94,14 +94,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "transformers";
-  version = "5.5.4";
+  version = "5.14.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "transformers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZqynYPj8VxH6BmvxHuw3lq16e2FFi3p8pw5of+vkz40=";
+    hash = "sha256-BmjfFETKt01Z7fYgL83KOSPthZBu19yU5IdITCrpEv0=";
   };
 
   build-system = [ setuptools ];
@@ -183,7 +184,6 @@ buildPythonPackage (finalAttrs: {
     mistral-common = [ mistral-common ] ++ mistral-common.optional-dependencies.image;
     chat-template = [
       jinja2
-      jmespath
     ];
     quality = [
       datasets
