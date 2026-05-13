From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.transformers: 5.5.4 -> 5.8.1
Date: Wed, 13 May 2026 16:12:32 +0000
Message-ID: <519841.patch.c1b26d0ffb03@nixpkgs.nixlore.dev>
In-Reply-To: <519841@nixpkgs.nixlore.dev>
References: <519841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519841/commits/c1b26d0ffb03a6f4c7960e56676f167389de6e3d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/transformers/compare/v5.5.4...v5.8.1

Changelog: https://github.com/huggingface/transformers/releases/tag/v5.8.1
---
 pkgs/development/python-modules/transformers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
index f10f55689c3d..b7a0f1f23eb1 100644
--- a/pkgs/development/python-modules/transformers/default.nix
+++ b/pkgs/development/python-modules/transformers/default.nix
@@ -94,14 +94,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "transformers";
-  version = "5.5.4";
+  version = "5.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "transformers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZqynYPj8VxH6BmvxHuw3lq16e2FFi3p8pw5of+vkz40=";
+    hash = "sha256-QEi1l5KUAC96DiTYcN8lcUdZKIRvfZqKN78N4uul0uE=";
   };
 
   build-system = [ setuptools ];
