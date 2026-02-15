From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.iamdata: 0.1.202602141 -> 0.1.202602151
Date: Sun, 15 Feb 2026 12:33:48 +0000
Message-ID: <490651.patch.d645ce61c926@nixpkgs.nixlore.dev>
In-Reply-To: <490651@nixpkgs.nixlore.dev>
References: <490651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490651/commits/d645ce61c9262291bd2ace2aae128f1827443552
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202602141...v0.1.202602151

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202602151
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index cf1ed2844b3c..8c3a55bb1c50 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202602141";
+  version = "0.1.202602151";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x51f35pTyCnqLC7lQv1cIti+hXKK3TLzz0IUR/5durI=";
+    hash = "sha256-u/CfbeZ4gb+tyomAA5fsXAY7qs5nOBDC8Vz5mNnWnho=";
   };
 
   __darwinAllowLocalNetworking = true;
