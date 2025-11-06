From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.extendMkDerivation: adjust default value documentation
Date: Thu, 06 Nov 2025 16:59:44 +0000
Message-ID: <459209.patch.d4f704a8f470@nixpkgs.nixlore.dev>
In-Reply-To: <459209@nixpkgs.nixlore.dev>
References: <459209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459209/commits/d4f704a8f470a30c70afa8f288ee67e3e203e6af
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 918e017d6436ce1683d92af1ee4949e606fb1933)
---
 lib/customisation.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index db138da4a2ef..4a8e10cf9cc7 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -752,11 +752,11 @@ rec {
     # Inputs
 
     `extendMkDerivation`-specific configurations
-    : `constructDrv`: Base build helper, the `mkDerivation`-like build helper to extend.
-    : `excludeDrvArgNames`: Argument names not to pass from the input fixed-point arguments to `constructDrv`. Note: It doesn't apply to the updating arguments returned by `extendDrvArgs`.
-    : `extendDrvArgs` : An extension (overlay) of the argument set, like the one taken by [overrideAttrs](#sec-pkg-overrideAttrs) but applied before passing to `constructDrv`.
-    : `inheritFunctionArgs`: Whether to inherit `__functionArgs` from the base build helper (default to `true`).
-    : `transformDrv`: Function to apply to the result derivation (default to `lib.id`).
+    : `constructDrv` (required): Base build helper, the `mkDerivation`-like build helper to extend.
+    : `excludeDrvArgNames` (default to `[ ]`): Argument names not to pass from the input fixed-point arguments to `constructDrv`. Note: It doesn't apply to the updating arguments returned by `extendDrvArgs`.
+    : `extendDrvArgs` (required): An extension (overlay) of the argument set, like the one taken by [overrideAttrs](#sec-pkg-overrideAttrs) but applied before passing to `constructDrv`.
+    : `inheritFunctionArgs` (default to `true`): Whether to inherit `__functionArgs` from the base build helper.
+    : `transformDrv` (default to `lib.id`): Function to apply to the result derivation.
 
     # Type
 
