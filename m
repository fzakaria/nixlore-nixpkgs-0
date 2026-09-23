From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.timm: 1.0.29 -> 1.0.30
Date: Wed, 23 Sep 2026 07:08:12 +0000
Message-ID: <566095.patch.421ea8e80e46@nixpkgs.nixlore.dev>
In-Reply-To: <566095@nixpkgs.nixlore.dev>
References: <566095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566095/commits/421ea8e80e46ee13ebcf06d39a812954f2561dd8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/pytorch-image-models/compare/v1.0.29...v1.0.30

Changelog: https://github.com/huggingface/pytorch-image-models/blob/v1.0.30/README.md#whats-new
---
 pkgs/development/python-modules/timm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/timm/default.nix b/pkgs/development/python-modules/timm/default.nix
index c9f71db36466..2d66bcb7e68b 100644
--- a/pkgs/development/python-modules/timm/default.nix
+++ b/pkgs/development/python-modules/timm/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "timm";
-  version = "1.0.29";
+  version = "1.0.30";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "huggingface";
     repo = "pytorch-image-models";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kmz6olMnxeD5MMiJnz3mcdz6RYO7T8kaP2+mJI2RAco=";
+    hash = "sha256-NUoyA0q67TU9U5O9sd51q7Q0rvRsHoOfwZ8epiFyKrw=";
   };
 
   # Fix torch 2.11.0 compatibility
