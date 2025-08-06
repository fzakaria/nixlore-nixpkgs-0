From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.tencentcloud-sdk-python: 3.0.1438 -> 3.0.1439
Date: Wed, 06 Aug 2025 12:17:03 +0000
Message-ID: <431444.patch.366ee1880aa3@nixpkgs.nixlore.dev>
In-Reply-To: <431444@nixpkgs.nixlore.dev>
References: <431444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431444/commits/366ee1880aa31d7c9d6f5b8843b35864f6e4b2fb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/refs/tags/3.0.1438...refs/tags/3.0.1439

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.0.1439/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index ff0bdd8afadd..8e2a5d28045a 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "tencentcloud-sdk-python";
-  version = "3.0.1438";
+  version = "3.0.1439";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = version;
-    hash = "sha256-8MP3orPbY0UbNXpUR2Z+sce80sgzyuFARNBZIUTyfGU=";
+    hash = "sha256-UIf++HKo2BLrBMKXoIXLjyCB0ZCtxMzaBibpptKOGU0=";
   };
 
   build-system = [ setuptools ];
