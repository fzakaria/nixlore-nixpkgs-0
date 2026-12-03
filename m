From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tencentcloud-sdk-python: 3.1.219 -> 3.1.220
Date: Thu, 03 Dec 2026 07:51:25 +0000
Message-ID: <596946.patch.38b7dbc45961@nixpkgs.nixlore.dev>
In-Reply-To: <596946@nixpkgs.nixlore.dev>
References: <596946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596946/commits/38b7dbc459617743b012aa0bd3da2df6f5f1bde3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.219...3.1.220

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.220/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index dcf7fe8e4fef..e8166e934f51 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.219";
+  version = "3.1.220";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-nq0eiQ1acv8JY1tHyHsgRxn1rgp4S1eYuvi2VNCKLw4=";
+    hash = "sha256-jcu52uB0QhRZ3BYmaFz95FOIAqaXsmUiNjO32jrtY9o=";
   };
 
   build-system = [ setuptools ];
