From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiobafi6: 0.10.1 -> 0.10.3
Date: Fri, 13 Nov 2026 20:45:34 +0000
Message-ID: <587827.patch.0912319653ce@nixpkgs.nixlore.dev>
In-Reply-To: <587827@nixpkgs.nixlore.dev>
References: <587827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587827/commits/0912319653cec0c8679504bd42b27a21f0b85889
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jfroy/aiobafi6/releases/tag/0.10.3
---
 pkgs/development/python-modules/aiobafi6/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aiobafi6/default.nix b/pkgs/development/python-modules/aiobafi6/default.nix
index 18325d9d0ce4..a2ae72652449 100644
--- a/pkgs/development/python-modules/aiobafi6/default.nix
+++ b/pkgs/development/python-modules/aiobafi6/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   poetry-core,
   protobuf,
-  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
   zeroconf,
@@ -12,20 +11,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiobafi6";
-  version = "0.10.1";
+  version = "0.10.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jfroy";
     repo = "aiobafi6";
     tag = finalAttrs.version;
-    hash = "sha256-EXLMrZobSICAmWPREjx5D8boj/S/3AH5+lsWQlTCl1g=";
+    hash = "sha256-FxuzYrVR+VA7tggFVyaxh785cn+n+/am8fI4l7IdLLQ=";
   };
 
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-  ];
-
   build-system = [ poetry-core ];
 
   dependencies = [
