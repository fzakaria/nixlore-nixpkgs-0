From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.tencentcloud-sdk-python: 3.0.1444 -> 3.0.1445
Date: Mon, 18 Aug 2025 11:46:29 +0000
Message-ID: <434709.patch.65a1bdf0865e@nixpkgs.nixlore.dev>
In-Reply-To: <434709@nixpkgs.nixlore.dev>
References: <434709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434709/commits/65a1bdf0865e446a9da48c361d1403b5e8b6d3fc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.0.1444...3.0.1445

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.0.1445/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index c41b632b38db..a3ee07cf0e6d 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "tencentcloud-sdk-python";
-  version = "3.0.1444";
+  version = "3.0.1445";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = version;
-    hash = "sha256-nuB6OYFDHfqhKFti96YAt6BYrdIqm357YPHm0mT90uY=";
+    hash = "sha256-VULwBaGKe2/TNZLjrdDT1SiaVc/RUBCjyyb8q5LjEoY=";
   };
 
   build-system = [ setuptools ];
