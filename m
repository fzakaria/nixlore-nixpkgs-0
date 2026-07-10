From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libmobility: 1.1.2 -> 1.2.0
Date: Fri, 10 Jul 2026 14:50:48 +0000
Message-ID: <540385.patch.c045eb888bea@nixpkgs.nixlore.dev>
In-Reply-To: <540385@nixpkgs.nixlore.dev>
References: <540385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540385/commits/c045eb888beaac7d024773b755329cc1e28007e8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stochasticHydroTools/libMobility/compare/v1.1.2...v1.2.0

Changelog: https://github.com/stochasticHydroTools/libMobility/releases/tag/v1.2.0
---
 pkgs/development/python-modules/libmobility/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libmobility/default.nix b/pkgs/development/python-modules/libmobility/default.nix
index 55be45cb8425..e99cf9f8b0e6 100644
--- a/pkgs/development/python-modules/libmobility/default.nix
+++ b/pkgs/development/python-modules/libmobility/default.nix
@@ -39,7 +39,7 @@ let
 in
 buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
   pname = "libmobility";
-  version = "1.1.2";
+  version = "1.2.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -47,7 +47,7 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     owner = "stochasticHydroTools";
     repo = "libMobility";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7jUpVR4bS9vkgeKN68of6VNZzGPlQMcRMBStQ+wFEx4=";
+    hash = "sha256-8GOQ+TY7WXIEzI+n3W+IpuEg+N5ZscjsAoE49Ob6uDQ=";
   };
 
   postPatch =
