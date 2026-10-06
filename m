From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.curl-cffi: 0.16.0 -> 0.16.3
Date: Tue, 06 Oct 2026 14:06:33 +0000
Message-ID: <570895.patch.fba7207de747@nixpkgs.nixlore.dev>
In-Reply-To: <570895@nixpkgs.nixlore.dev>
References: <570895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570895/commits/fba7207de747602aa13975dc53371c27467a776a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lexiforest/curl_cffi/compare/v0.16.0...v0.16.3

Changelog: https://github.com/lexiforest/curl_cffi/releases/tag/v0.16.3
---
 pkgs/development/python-modules/curl-cffi/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
index d46265dd2449..8af8e49da889 100644
--- a/pkgs/development/python-modules/curl-cffi/default.nix
+++ b/pkgs/development/python-modules/curl-cffi/default.nix
@@ -16,10 +16,8 @@
   pytest-asyncio,
   pytest-trio,
   pytestCheckHook,
-  python,
   python-multipart,
   rich,
-  stdenv,
   trustme,
   uvicorn,
   websockets,
@@ -27,14 +25,14 @@
 }:
 buildPythonPackage rec {
   pname = "curl-cffi";
-  version = "0.16.0";
+  version = "0.16.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lexiforest";
     repo = "curl_cffi";
     tag = "v${version}";
-    hash = "sha256-VqfJS6vztIBIkOW+ZrY7JSiuJsxBBqxRbqeQyWR7bTo=";
+    hash = "sha256-KagVuHhsHmA5/CY/1y5GLOFXx2ETPud6xk2vn4sG1hI=";
   };
 
   patches = [ ./use-system-libs.patch ];
