From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.iamdata: 0.1.202604281 -> 0.1.202604291
Date: Thu, 30 Apr 2026 06:48:51 +0000
Message-ID: <514965.patch.3e48cb973397@nixpkgs.nixlore.dev>
In-Reply-To: <514965@nixpkgs.nixlore.dev>
References: <514965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514965/commits/3e48cb9733979916514e0d123b194581b6917b1e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202604281...v0.1.202604291

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202604291
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index b32847cf3012..5c11f8fade6c 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202604281";
+  version = "0.1.202604291";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8evw78YKTofoMEp+yHdzN0NdMX5aeP63ax3DsBwaSYA=";
+    hash = "sha256-0L3au82eESpqzJ2hg9SeQo2a5faVSqnQWBNydqpPUQ8=";
   };
 
   __darwinAllowLocalNetworking = true;
