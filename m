From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.iamdata: 0.1.202605161 -> 0.1.202605171
Date: Sun, 17 May 2026 21:21:34 +0000
Message-ID: <521377.patch.ef94c1c68bad@nixpkgs.nixlore.dev>
In-Reply-To: <521377@nixpkgs.nixlore.dev>
References: <521377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521377/commits/ef94c1c68bada8e5b9350f37b270890936a2b8f2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202605161...v0.1.202605171

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202605171
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 7bee62f6382d..7642871d9e24 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202605161";
+  version = "0.1.202605171";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yFoAy+jtvHyEngFKAisA8esRKdJNJqG4WDF9uWykaQk=";
+    hash = "sha256-GOo1K3nDzF3S3sUp6kvzYWdoAoO94ttKOtNLiPliMY4=";
   };
 
   __darwinAllowLocalNetworking = true;
