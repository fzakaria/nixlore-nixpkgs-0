From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qiskit: 2.5.2 -> 2.6.2
Date: Sun, 14 Jun 2026 06:11:33 +0000
Message-ID: <531567.patch.96577d77f880@nixpkgs.nixlore.dev>
In-Reply-To: <531567@nixpkgs.nixlore.dev>
References: <531567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531567/commits/96577d77f880add56984ace8a0108a38a63758bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qiskit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
index 6e71538433d4..0ba9dc47edce 100644
--- a/pkgs/development/python-modules/qiskit/default.nix
+++ b/pkgs/development/python-modules/qiskit/default.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "qiskit";
-  version = "2.5.2";
+  version = "2.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Qiskit";
     repo = "qiskit";
     tag = finalAttrs.version;
-    hash = "sha256-pN2JatI27bX0jEw0Y6QrtFFr+WfO+WMMSBYvKbYrmMg=";
+    hash = "sha256-yVn1Ds00TxUARjgd2EyboR/bs7RS3m/VtQIfecy41W0=";
   };
 
   nativeBuildInputs = [
@@ -60,7 +60,7 @@ buildPythonPackage (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src pname version;
-    hash = "sha256-9pEvbSm28zTtyw20AzEvTCxobtLOPKFM/3DWA2we7S8=";
+    hash = "sha256-pFYtZ2jtc3xJhQsXNExsyM3xPY0e9DrUAe5Y3t0zvJ8=";
   };
 
   dependencies = [
