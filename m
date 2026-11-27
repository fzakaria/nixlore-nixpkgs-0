From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.214 -> 3.1.216
Date: Fri, 27 Nov 2026 07:38:49 +0000
Message-ID: <594001.patch.dfe9fa028ed2@nixpkgs.nixlore.dev>
In-Reply-To: <594001@nixpkgs.nixlore.dev>
References: <594001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594001/commits/dfe9fa028ed2c7af08a2c1b4f5a30da0b3bb98f7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.214...3.1.216

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.216/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 9d150203c4e9..d29bcb3d5d94 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.214";
+  version = "3.1.216";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-fH1Vqb7/CCgPxxuvE6/NLypTyHxvJPlmDmpfyEM0sdA=";
+    hash = "sha256-hJQEIL+K0shrCkbCL9EngIQVPRseE7nV9YfzhNLaggs=";
   };
 
   build-system = [ setuptools ];
