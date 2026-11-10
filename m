From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.menshen-client: pytest-cov -> pytest-cov-stub
Date: Tue, 10 Nov 2026 16:19:05 +0000
Message-ID: <586222.patch.4c31d900b43f@nixpkgs.nixlore.dev>
In-Reply-To: <586222@nixpkgs.nixlore.dev>
References: <586222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586222/commits/4c31d900b43f24afd121f1791d9d1c2d62f70f67
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/menshen-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/menshen-client/default.nix b/pkgs/development/python-modules/menshen-client/default.nix
index e197f219cd31..b99a6709d24a 100644
--- a/pkgs/development/python-modules/menshen-client/default.nix
+++ b/pkgs/development/python-modules/menshen-client/default.nix
@@ -5,7 +5,7 @@
   uv-build,
   requests,
   pytestCheckHook,
-  pytest-cov,
+  pytest-cov-stub,
   pytest-responses,
 }:
 
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytestCheckHook
-    pytest-cov
+    pytest-cov-stub
     pytest-responses
   ];
   pythonImportsCheck = [ "menshen_client" ];
