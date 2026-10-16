From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.iamdata: 0.1.202610141 -> 0.1.202610151
Date: Fri, 16 Oct 2026 07:13:10 +0000
Message-ID: <574738.patch.f28a0b9409fa@nixpkgs.nixlore.dev>
In-Reply-To: <574738@nixpkgs.nixlore.dev>
References: <574738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574738/commits/f28a0b9409fa36df97e6043fce72864e3e7d9c9e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610141...v0.1.202610151

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610151
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index fecee8971c0c..3f57eb49b8aa 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610141";
+  version = "0.1.202610151";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j5gIonFxTUH6lWrKqDmrxDXIk1y+q8CcmEBPQPAB2eQ=";
+    hash = "sha256-O0Ij8FB+aDWLlyv3VuCzNk97LWc0IOfn5BZeY8ss5IE=";
   };
 
   __darwinAllowLocalNetworking = true;
