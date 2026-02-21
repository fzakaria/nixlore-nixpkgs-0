From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.iamdata: 0.1.202602201 -> 0.1.202602211
Date: Sat, 21 Feb 2026 08:13:01 +0000
Message-ID: <492695.patch.5b0ef442caff@nixpkgs.nixlore.dev>
In-Reply-To: <492695@nixpkgs.nixlore.dev>
References: <492695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492695/commits/5b0ef442caffacd41f15d7186bdb017b93de191d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202602201...v0.1.202602211

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202602211
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index e95f7205f2be..fb74fe1daee8 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202602201";
+  version = "0.1.202602211";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ibtNY6Kim3JhnZxMKiPWfZPHudN6iXCWXW272Sy+UgI=";
+    hash = "sha256-FIJyD7ovyjiY6hJVjt19ZzTbSDnIaJ2R0BA2Pd7okG0=";
   };
 
   __darwinAllowLocalNetworking = true;
