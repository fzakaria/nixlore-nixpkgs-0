From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202608271 -> 0.1.202608291
Date: Sat, 29 Aug 2026 09:11:16 +0000
Message-ID: <557639.patch.fa8cfb807a81@nixpkgs.nixlore.dev>
In-Reply-To: <557639@nixpkgs.nixlore.dev>
References: <557639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557639/commits/fa8cfb807a81f01962ebb7f5e0e9fb454f494d50
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202608271...v0.1.202608291

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202608291
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 0a51397d13a5..6c972f1db2c7 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202608271";
+  version = "0.1.202608291";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i+6Ot7DBsybZONiYc9oHaGjasNkYWxaNZl/u8vVcpz0=";
+    hash = "sha256-SuoWa7ZOuY89GgOKjscYEtiNst7Dv0jO3dm24kGpAd8=";
   };
 
   __darwinAllowLocalNetworking = true;
