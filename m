From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.iamdata: 0.1.202611031 -> 0.1.202611041
Date: Wed, 04 Nov 2026 08:48:49 +0000
Message-ID: <583103.patch.1b2b096e9432@nixpkgs.nixlore.dev>
In-Reply-To: <583103@nixpkgs.nixlore.dev>
References: <583103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583103/commits/1b2b096e94328f745fd100b422b96f0f8c4a557f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202611031...v0.1.202611041

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202611041
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index ae520207a411..fd4e0af361a4 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611031";
+  version = "0.1.202611041";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CmFFIqJ+gDpnm9taT+EUh74CfRTZLUgEYQcD8PQJDyA=";
+    hash = "sha256-QL6dPA4kSf6yW2cRI1jfqRV3ARrKvQFBq651u5nd1rc=";
   };
 
   __darwinAllowLocalNetworking = true;
