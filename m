From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.httpx-sse: tests depend on starlette
Date: Sun, 09 Nov 2025 03:56:35 +0000
Message-ID: <459958.patch.c55fb54628a8@nixpkgs.nixlore.dev>
In-Reply-To: <459958@nixpkgs.nixlore.dev>
References: <459958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459958/commits/c55fb54628a8a300b99af2e6a7ba79aee3c89c85
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpx-sse/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/httpx-sse/default.nix b/pkgs/development/python-modules/httpx-sse/default.nix
index af17e3a88124..1e12ec115c3e 100644
--- a/pkgs/development/python-modules/httpx-sse/default.nix
+++ b/pkgs/development/python-modules/httpx-sse/default.nix
@@ -9,6 +9,7 @@
   setuptools-scm,
   setuptools,
   sse-starlette,
+  starlette,
 }:
 
 buildPythonPackage rec {
@@ -37,6 +38,7 @@ buildPythonPackage rec {
     pytest-cov-stub
     pytestCheckHook
     sse-starlette
+    starlette
   ];
 
   meta = with lib; {
