From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.extendMkDerivation: document the typical usage of inheritFunctionArgs
Date: Thu, 06 Nov 2025 11:56:52 +0000
Message-ID: <459124.patch.d75b20351468@nixpkgs.nixlore.dev>
In-Reply-To: <459124@nixpkgs.nixlore.dev>
References: <459124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459124/commits/d75b2035146827347f53918004d95fcba65be7a0
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 0422ea05b576..77875d91d38f 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -775,6 +775,7 @@ rec {
 
       `inheritFunctionArgs` (default to `true`)
       : Whether to inherit `__functionArgs` from the base build helper.
+        Set `inheritFunctionArgs` to `false` when `extendDrvArgs`'s `args` set pattern does not contain an ellipsis.
 
       `transformDrv` (default to `lib.id`)
       : Function to apply to the result derivation.
