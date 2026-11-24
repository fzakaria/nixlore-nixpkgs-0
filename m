From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.212 -> 3.1.213
Date: Tue, 24 Nov 2026 09:24:00 +0000
Message-ID: <592500.patch.970317fec42e@nixpkgs.nixlore.dev>
In-Reply-To: <592500@nixpkgs.nixlore.dev>
References: <592500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592500/commits/970317fec42e4cc3d69a3356817d50e2a8bfc0e5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.212...3.1.213

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.213/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index c14661e51652..2302432bd2a3 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.212";
+  version = "3.1.213";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-i/xYdnNJ5mjm+hr/d8CQeZ7hXiYZ2YhI5+t1vvAOFso=";
+    hash = "sha256-0tRRXonzFiDaZxsAN0BBz9MuuqO9e0U0LE0T1fQrx84=";
   };
 
   build-system = [ setuptools ];
