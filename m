From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.iamdata: 0.1.202611011 -> 0.1.202611021
Date: Tue, 03 Nov 2026 10:01:11 +0000
Message-ID: <582621.patch.09bd1516aad5@nixpkgs.nixlore.dev>
In-Reply-To: <582621@nixpkgs.nixlore.dev>
References: <582621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582621/commits/09bd1516aad599ecb7b80d88abef33f120a0c27f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202611011...v0.1.202611021

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202611021
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index b1a61ad04bbd..394d18281ca7 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611011";
+  version = "0.1.202611021";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ktpwz1ArRIfgapK8Ql51uNMLfAfCUF5qdk6VqcdnOz8=";
+    hash = "sha256-c/54EZxmxPoE9Px26UpM8/gTEJ9gnT7OFHH8WVYj7QA=";
   };
 
   __darwinAllowLocalNetworking = true;
