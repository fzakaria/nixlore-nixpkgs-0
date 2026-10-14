From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202610131 -> 0.1.202610141
Date: Wed, 14 Oct 2026 07:01:10 +0000
Message-ID: <573918.patch.17da510c4107@nixpkgs.nixlore.dev>
In-Reply-To: <573918@nixpkgs.nixlore.dev>
References: <573918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573918/commits/17da510c410786b6d4c941de09a21cfe51337c19
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610131...v0.1.202610141

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610141
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 65c7035e0b93..fecee8971c0c 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610131";
+  version = "0.1.202610141";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HDVx1FSV4EVKGQN4loPC4zFq7k+4684FPrkygG5O0vE=";
+    hash = "sha256-j5gIonFxTUH6lWrKqDmrxDXIk1y+q8CcmEBPQPAB2eQ=";
   };
 
   __darwinAllowLocalNetworking = true;
