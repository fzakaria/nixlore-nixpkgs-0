From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skorch: add openssl to test dependencies
Date: Tue, 23 Jun 2026 21:06:03 +0000
Message-ID: <534741.patch.eecfc0dc34f9@nixpkgs.nixlore.dev>
In-Reply-To: <534741@nixpkgs.nixlore.dev>
References: <534741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534741/commits/eecfc0dc34f9a92f4eb65410cf6197dd93fdaa6e
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skorch/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/skorch/default.nix b/pkgs/development/python-modules/skorch/default.nix
index 842ae617b8e0..b916413ab003 100644
--- a/pkgs/development/python-modules/skorch/default.nix
+++ b/pkgs/development/python-modules/skorch/default.nix
@@ -12,6 +12,7 @@
   tqdm,
   flaky,
   llvmPackages,
+  openssl,
   pandas,
   pytest-cov-stub,
   pytestCheckHook,
@@ -45,6 +46,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     flaky
+    openssl
     pytest-cov-stub
     pytestCheckHook
     safetensors
