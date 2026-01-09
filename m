From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.tencentcloud-sdk-python: 3.1.28 -> 3.1.29
Date: Fri, 09 Jan 2026 08:42:46 +0000
Message-ID: <478328.patch.36c651040d67@nixpkgs.nixlore.dev>
In-Reply-To: <478328@nixpkgs.nixlore.dev>
References: <478328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478328/commits/36c651040d6782596a0784a04a79d49d154c3947
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.28...3.1.29

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.29/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 2e1f1bd0ba30..570e2137d191 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.28";
+  version = "3.1.29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-Mbvk7ki/WOFCMiOVUjsaSTggzm/osLs63m9861JOrKA=";
+    hash = "sha256-uXn5UyJ6cwLclo5QnnKTEf5b29OdGrxE1CdGp2u4SqI=";
   };
 
   build-system = [ setuptools ];
