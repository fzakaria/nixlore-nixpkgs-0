From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202608031 -> 0.1.202608041
Date: Tue, 04 Aug 2026 19:31:48 +0000
Message-ID: <549269.patch.b16814590b0e@nixpkgs.nixlore.dev>
In-Reply-To: <549269@nixpkgs.nixlore.dev>
References: <549269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549269/commits/b16814590b0e915f9800f0b0f8ded2a55771ae8d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202608031...v0.1.202608041

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202608041
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index fb58f9f99440..9ec7a5d002a3 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202608031";
+  version = "0.1.202608041";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pOaSqBOTIwEDqXMHVeCXcSckbbpKaaa7UkwibnOhLhQ=";
+    hash = "sha256-q+zLaZffwn4Ytpv1zxkNMj7bVExLVIoPdGFUTAxrmJc=";
   };
 
   __darwinAllowLocalNetworking = true;
