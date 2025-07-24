From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.timm: 1.0.18 -> 1.0.19
Date: Thu, 24 Jul 2025 07:30:46 +0000
Message-ID: <427985.patch.9684fa7464f3@nixpkgs.nixlore.dev>
In-Reply-To: <427985@nixpkgs.nixlore.dev>
References: <427985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427985/commits/9684fa7464f3f4539f67c3497cf665e202237621
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/pytorch-image-models/compare/refs/tags/v1.0.18...refs/tags/v1.0.19

Changelog: https://github.com/huggingface/pytorch-image-models/blob/v1.0.19/README.md#whats-new
---
 pkgs/development/python-modules/timm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/timm/default.nix b/pkgs/development/python-modules/timm/default.nix
index 11e38f6a74d0..e453569909a0 100644
--- a/pkgs/development/python-modules/timm/default.nix
+++ b/pkgs/development/python-modules/timm/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "timm";
-  version = "1.0.18";
+  version = "1.0.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "pytorch-image-models";
     tag = "v${version}";
-    hash = "sha256-/48gbsIS0bKbm98vzFKJQ8YD8H9z+iamN5keOYL5Lfk=";
+    hash = "sha256-IHppBCjyEZRdnPpPqL5VKIMov5lbHe9Wu9m9K9+am7o=";
   };
 
   build-system = [ pdm-backend ];
