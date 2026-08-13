From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.transformers: 5.14.1 -> 5.15.0
Date: Thu, 13 Aug 2026 21:35:45 +0000
Message-ID: <552435.patch.43eff402a621@nixpkgs.nixlore.dev>
In-Reply-To: <552435@nixpkgs.nixlore.dev>
References: <552435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552435/commits/43eff402a621f5e5db8f1502d9da6a505e42aa55
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/transformers/compare/v5.14.1...v5.15.0

Changelog: https://github.com/huggingface/transformers/releases/tag/v5.15.0
---
 pkgs/development/python-modules/transformers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
index 5b3a43e5d4ba..35c19c296084 100644
--- a/pkgs/development/python-modules/transformers/default.nix
+++ b/pkgs/development/python-modules/transformers/default.nix
@@ -94,7 +94,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "transformers";
-  version = "5.14.1";
+  version = "5.15.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -102,7 +102,7 @@ buildPythonPackage (finalAttrs: {
     owner = "huggingface";
     repo = "transformers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BmjfFETKt01Z7fYgL83KOSPthZBu19yU5IdITCrpEv0=";
+    hash = "sha256-DAQrsE2onVc2/MWJlGmlXFBzai5/ysAxpPEFMxDo7wI=";
   };
 
   build-system = [ setuptools ];
