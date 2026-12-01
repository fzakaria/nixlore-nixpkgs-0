From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611301 -> 0.1.202612011
Date: Tue, 01 Dec 2026 07:51:20 +0000
Message-ID: <595995.patch.c354349b6654@nixpkgs.nixlore.dev>
In-Reply-To: <595995@nixpkgs.nixlore.dev>
References: <595995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595995/commits/c354349b6654aaba5d66221a4de601967637d86e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611301...v0.1.202612011

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612011
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 25ec4e6cbe29..55c414291a2f 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611301";
+  version = "0.1.202612011";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-63NttNDICUD/ZVKEUajkekfCnvuBbOsxIiUVTTWoZmw=";
+    hash = "sha256-+hEpA2MK6yIQ2oLnDs/guoqSjroxmJl2HK3/6fH5xGk=";
   };
 
   __darwinAllowLocalNetworking = true;
