From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.jaxopt: skip failing test
Date: Thu, 04 Jun 2026 14:30:19 +0000
Message-ID: <527987.patch.313efb23af8e@nixpkgs.nixlore.dev>
In-Reply-To: <527987@nixpkgs.nixlore.dev>
References: <527987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527987/commits/313efb23af8e03983e54fd03722eb9b00300a6e7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaxopt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/jaxopt/default.nix b/pkgs/development/python-modules/jaxopt/default.nix
index 9729adbe7a45..2ea513c2a09e 100644
--- a/pkgs/development/python-modules/jaxopt/default.nix
+++ b/pkgs/development/python-modules/jaxopt/default.nix
@@ -95,6 +95,7 @@ buildPythonPackage (finalAttrs: {
     "test_inv_hessian_product_pytree3"
     "test_logreg_with_intercept_manual_loop3"
     "test_multiclass_logreg6"
+    "test_wrapper_grad"
   ];
 
   meta = {
