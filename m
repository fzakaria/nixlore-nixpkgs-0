From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.iamdata: 0.1.202607281 -> 0.1.202607291
Date: Wed, 29 Jul 2026 09:18:17 +0000
Message-ID: <547022.patch.ee8a9f91ddda@nixpkgs.nixlore.dev>
In-Reply-To: <547022@nixpkgs.nixlore.dev>
References: <547022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547022/commits/ee8a9f91dddadac43d39a254c0759180a0e19033
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202607281...v0.1.202607291

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202607291
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index a439b5a7c875..80272a918fb9 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202607281";
+  version = "0.1.202607291";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YJTY/+74j9RWCNqBbo5ktOw9Xp4IEfMs+6R9tohJA3s=";
+    hash = "sha256-0XFHpjmozeIL788JBeb1wzJMYA+GQ0cjSfa1Y5Cqqmk=";
   };
 
   __darwinAllowLocalNetworking = true;
