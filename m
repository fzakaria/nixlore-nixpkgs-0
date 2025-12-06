From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python3Packages.httpcore: remove unused dependencies
Date: Sat, 06 Dec 2025 00:05:36 +0000
Message-ID: <468267.patch.677e3c93f7d6@nixpkgs.nixlore.dev>
In-Reply-To: <468267@nixpkgs.nixlore.dev>
References: <468267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468267/commits/677e3c93f7d6285b7ea36b0039e794031a14b8d8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2e7e7c71d33e506e64a98f1a4732945b5fecf926)
---
 pkgs/development/python-modules/httpcore/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/httpcore/default.nix b/pkgs/development/python-modules/httpcore/default.nix
index 100a3d25e772..c3c364876a65 100644
--- a/pkgs/development/python-modules/httpcore/default.nix
+++ b/pkgs/development/python-modules/httpcore/default.nix
@@ -8,8 +8,6 @@
   hatch-fancy-pypi-readme,
   h11,
   h2,
-  pproxy,
-  pytest-asyncio,
   pytest-httpbin,
   pytest-trio,
   pytestCheckHook,
@@ -54,8 +52,6 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
-    pproxy
-    pytest-asyncio
     pytest-httpbin
     pytest-trio
     pytestCheckHook
