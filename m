From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zarr: 3.1.5 -> 3.2.1
Date: Wed, 01 Jul 2026 19:49:37 +0000
Message-ID: <537555.patch.d5e5b4229ee5@nixpkgs.nixlore.dev>
In-Reply-To: <537555@nixpkgs.nixlore.dev>
References: <537555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537555/commits/d5e5b4229ee5d1c19d665b85044efc5f492db7d5
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zarr/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
index 5a39ed30ba26..8b3a6c605b86 100644
--- a/pkgs/development/python-modules/zarr/default.nix
+++ b/pkgs/development/python-modules/zarr/default.nix
@@ -31,20 +31,21 @@
   hypothesis,
   numpydoc,
   pytest-asyncio,
+  pytest-benchmark,
   pytestCheckHook,
   tomlkit,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "zarr";
-  version = "3.1.5";
+  version = "3.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zarr-developers";
     repo = "zarr-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1Kx8gN1JiaY4eHmwpdilvJ8+NdnzxhDvn7YZjphgtZw=";
+    hash = "sha256-WExQT/Je+esq0dv9HtPxGt7ioJgIwW8cGNuPwM+ANEc=";
   };
 
   build-system = [
@@ -84,6 +85,7 @@ buildPythonPackage (finalAttrs: {
     hypothesis
     numpydoc
     pytest-asyncio
+    pytest-benchmark
     pytestCheckHook
     tomlkit
   ]
