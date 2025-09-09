From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.tencentcloud-sdk-python: 3.0.1455 -> 3.0.1456
Date: Tue, 09 Sep 2025 11:11:54 +0000
Message-ID: <441435.patch.608ab3e4b41d@nixpkgs.nixlore.dev>
In-Reply-To: <441435@nixpkgs.nixlore.dev>
References: <441435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441435/commits/608ab3e4b41d347eb6d593a1f9e20d952966b9bf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.0.1455...3.0.1456

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.0.1456/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 73815459a5af..1534fa6dff1d 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "tencentcloud-sdk-python";
-  version = "3.0.1455";
+  version = "3.0.1456";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = version;
-    hash = "sha256-MU5nvCZ86JvA+/2D29UVVqO45Wemr9uvvrtpeHTGS7E=";
+    hash = "sha256-9lheDbGeETOVkpSJ4G857i52lKd4ThxLJavSlGHcqxY=";
   };
 
   build-system = [ setuptools ];
