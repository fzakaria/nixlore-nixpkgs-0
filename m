From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.greenplanet-energy-api: don't test coverage
Date: Sun, 22 Mar 2026 18:45:42 +0000
Message-ID: <502273.patch.ca7652a21b70@nixpkgs.nixlore.dev>
In-Reply-To: <502273@nixpkgs.nixlore.dev>
References: <502273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502273/commits/ca7652a21b702d416bdf5d699e3cbb4dc6a5b949
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/greenplanet-energy-api/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/greenplanet-energy-api/default.nix b/pkgs/development/python-modules/greenplanet-energy-api/default.nix
index f712f3ba3a0a..5aa98eb06ffb 100644
--- a/pkgs/development/python-modules/greenplanet-energy-api/default.nix
+++ b/pkgs/development/python-modules/greenplanet-energy-api/default.nix
@@ -5,7 +5,7 @@
   setuptools,
   aiohttp,
   pytest-asyncio,
-  pytest-cov,
+  pytest-cov-stub,
   aioresponses,
   pytestCheckHook,
 }:
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytest-asyncio
-    pytest-cov
+    pytest-cov-stub
     aioresponses
     pytestCheckHook
   ];
