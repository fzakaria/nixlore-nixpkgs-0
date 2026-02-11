From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.iamdata: 0.1.202602091 -> 0.1.202602101
Date: Wed, 11 Feb 2026 15:39:26 +0000
Message-ID: <489442.patch.73a53c0d112b@nixpkgs.nixlore.dev>
In-Reply-To: <489442@nixpkgs.nixlore.dev>
References: <489442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489442/commits/73a53c0d112b5de6e2678074f8e3f532d35a80c2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202602091...v0.1.202602101

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202602101
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index a50f2a015405..c09d90c339a4 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202602091";
+  version = "0.1.202602101";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5WosZuh7PKoAsaSRADiuIRR8xmk8jBcSK078IjUcleE=";
+    hash = "sha256-Vfnfla83avjB+m4xMFQYwlQOQOPVyY1kantSTmgFTnk=";
   };
 
   __darwinAllowLocalNetworking = true;
