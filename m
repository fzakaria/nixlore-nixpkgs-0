From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.203 -> 3.1.204
Date: Sat, 07 Nov 2026 09:36:35 +0000
Message-ID: <584355.patch.6b887e7f0e4b@nixpkgs.nixlore.dev>
In-Reply-To: <584355@nixpkgs.nixlore.dev>
References: <584355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584355/commits/6b887e7f0e4bd1f03a680722139cc30fe2243623
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.203...3.1.204

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.204/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 5e6b23f66690..bd875297e932 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.203";
+  version = "3.1.204";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-LPH1uqX/ffneFA+DyYuJe6Zm+JlkrE48XYW8FY69n2c=";
+    hash = "sha256-cbhSEvHZGhv4P4ZeeBkaB/bx0MnBO02q/nFC9GboshU=";
   };
 
   build-system = [ setuptools ];
