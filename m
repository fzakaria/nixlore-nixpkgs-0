From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tencentcloud-sdk-python: 3.1.192 -> 3.1.193
Date: Fri, 23 Oct 2026 10:47:01 +0000
Message-ID: <577753.patch.1fe5dd7b3935@nixpkgs.nixlore.dev>
In-Reply-To: <577753@nixpkgs.nixlore.dev>
References: <577753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577753/commits/1fe5dd7b39353622cb1d87c7ffda76a1ca7daea2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.192...3.1.193

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.193/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index c6ee39b5ed0a..f1012e2174f9 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.192";
+  version = "3.1.193";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-IqiXSCZpsBbk+Qb2mxRSxPi3S1TjwSO9VXT2MzSGfUk=";
+    hash = "sha256-BenzCJGSdi9BEPIBjm+Do/LAaYCdhaHCTqHVTygvBTw=";
   };
 
   build-system = [ setuptools ];
