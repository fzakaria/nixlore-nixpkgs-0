From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.213 -> 3.1.214
Date: Wed, 25 Nov 2026 10:48:45 +0000
Message-ID: <592981.patch.4bc0b8d8700e@nixpkgs.nixlore.dev>
In-Reply-To: <592981@nixpkgs.nixlore.dev>
References: <592981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592981/commits/4bc0b8d8700eb9e8353f19f08b17004331727a37
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.213...3.1.214

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.214/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 2302432bd2a3..9d150203c4e9 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.213";
+  version = "3.1.214";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-0tRRXonzFiDaZxsAN0BBz9MuuqO9e0U0LE0T1fQrx84=";
+    hash = "sha256-fH1Vqb7/CCgPxxuvE6/NLypTyHxvJPlmDmpfyEM0sdA=";
   };
 
   build-system = [ setuptools ];
