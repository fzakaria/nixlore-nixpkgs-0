From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] adios2: remove unused enabledTestPaths
Date: Fri, 21 Nov 2025 15:43:15 +0000
Message-ID: <463788.patch.bd126cfdff59@nixpkgs.nixlore.dev>
In-Reply-To: <463788@nixpkgs.nixlore.dev>
References: <463788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463788/commits/bd126cfdff59ba65fb249eda85b086a2b16c415c
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enabledTestPaths was used by pytestCheckHook.
---
 pkgs/by-name/ad/adios2/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ad/adios2/package.nix b/pkgs/by-name/ad/adios2/package.nix
index 4daa1f6bce21..a8e3a72ab688 100644
--- a/pkgs/by-name/ad/adios2/package.nix
+++ b/pkgs/by-name/ad/adios2/package.nix
@@ -181,10 +181,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelChecking = false;
 
-  enabledTestPaths = [
-    "../testing/adios2/python/Test*.py"
-  ];
-
   __darwinAllowLocalNetworking = finalAttrs.finalPackage.doCheck && mpiSupport;
 
   nativeCheckInputs = [
