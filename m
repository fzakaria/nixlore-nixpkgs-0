From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611041 -> 0.1.202611051
Date: Thu, 05 Nov 2026 07:27:47 +0000
Message-ID: <583497.patch.8b44e99921b8@nixpkgs.nixlore.dev>
In-Reply-To: <583497@nixpkgs.nixlore.dev>
References: <583497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583497/commits/8b44e99921b8aee9c8aed124e44fb1d221324b36
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202611041...v0.1.202611051

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202611051
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index fd4e0af361a4..efc1ce680c21 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611041";
+  version = "0.1.202611051";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QL6dPA4kSf6yW2cRI1jfqRV3ARrKvQFBq651u5nd1rc=";
+    hash = "sha256-JwP9nyBkQ8WLlJzOFUP5JU6d/X+MvvpPj/aajxE/vE0=";
   };
 
   __darwinAllowLocalNetworking = true;
