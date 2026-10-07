From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3Packages.python-hotspring: 2.1.0 -> 3.1.0
Date: Wed, 07 Oct 2026 16:29:57 +0000
Message-ID: <571402.patch.aa66278ba0ca@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/aa66278ba0cab70974350fc2d98949a8cca30745
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Moustachauve/python-hotspring/releases/tag/v3.1.0
---
 .../development/python-modules/python-hotspring/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-hotspring/default.nix b/pkgs/development/python-modules/python-hotspring/default.nix
index e36264caf8ba..8a83dcc307c2 100644
--- a/pkgs/development/python-modules/python-hotspring/default.nix
+++ b/pkgs/development/python-modules/python-hotspring/default.nix
@@ -11,19 +11,20 @@
   pytest-cov-stub,
   pytestCheckHook,
   python-backoff,
+  syrupy_6,
   yarl,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "python-hotspring";
-  version = "2.1.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Moustachauve";
     repo = "python-hotspring";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TE/Gp2jXHjm3iSdh6aGg9ieT+OISype5CYTp17SdVxs=";
+    hash = "sha256-nxNoP14fb/kh9IysFUA9kJFLeeryQJiiivmzRezl01Q=";
   };
 
   build-system = [ poetry-core ];
@@ -42,6 +43,7 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
+    syrupy_6
   ];
 
   pythonImportsCheck = [ "hotspring" ];
