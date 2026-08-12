From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tencentcloud-sdk-python: 3.1.154 -> 3.1.155
Date: Wed, 12 Aug 2026 10:34:13 +0000
Message-ID: <551814.patch.f84cfa3808a6@nixpkgs.nixlore.dev>
In-Reply-To: <551814@nixpkgs.nixlore.dev>
References: <551814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551814/commits/f84cfa3808a6c557841c61b6d97d04ac712dee2b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.154...3.1.155

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.155/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 7e94b9d9d44c..406d2507bb49 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.154";
+  version = "3.1.155";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-e6VJ05xoYQleTALevAoirYSHOqKEU56rsdpgd7Kq8/4=";
+    hash = "sha256-4pt3iEsLYOUil6qB0FVgstbW21jpKZUXiNdqxUPdtco=";
   };
 
   build-system = [ setuptools ];
