From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.194 -> 3.1.195
Date: Tue, 27 Oct 2026 08:06:07 +0000
Message-ID: <579576.patch.0a796b172de1@nixpkgs.nixlore.dev>
In-Reply-To: <579576@nixpkgs.nixlore.dev>
References: <579576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579576/commits/0a796b172de17fc2f23c0f1ed9980bba0410c905
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.194...3.1.195

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.195/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index fe00f20ededb..302f27270d1b 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.194";
+  version = "3.1.195";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-u2kQHHOagxyTpJ/6M/85ATsnFbbueBwhdSEldrgvMwc=";
+    hash = "sha256-DzfF6pJojL+HYqzYwXM+7dbPtJJBAYk2bbJGboQmJtM=";
   };
 
   build-system = [ setuptools ];
