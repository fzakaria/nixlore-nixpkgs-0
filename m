From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python313Packages.iamdata: 0.1.202512191 -> 0.1.202512201
Date: Sun, 14 Dec 2025 03:01:06 +0000
Message-ID: <470595.patch.2425aa0e088f@nixpkgs.nixlore.dev>
In-Reply-To: <470595@nixpkgs.nixlore.dev>
References: <470595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470595/commits/2425aa0e088fde598909dfe2ee97e2a60a1863b1
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202512191...v0.1.202512201

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202512201
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index fc0f452219d5..a44495c26bf4 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "iamdata";
-  version = "0.1.202512191";
+  version = "0.1.202512201";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${version}";
-    hash = "sha256-HW6xdGLAVuziYwR5NWkjfc4S0LPJ5wjIhnnUtvrrtwk=";
+    hash = "sha256-iByhDqvNbWfSC8b/3stGjGDPjd1bX7SerPfqG+VxHlw=";
   };
 
   __darwinAllowLocalNetworking = true;
