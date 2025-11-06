From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.extendMkDerivation: document the typical usage of inheritFunctionArgs
Date: Thu, 06 Nov 2025 16:59:46 +0000
Message-ID: <459209.patch.3930eee7b0ee@nixpkgs.nixlore.dev>
In-Reply-To: <459209@nixpkgs.nixlore.dev>
References: <459209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459209/commits/3930eee7b0ee22cf38e400c0d664dce0bc70ecf0
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d75b2035146827347f53918004d95fcba65be7a0)
---
 lib/customisation.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 18d94f2b8cf5..aaf0cf20fc9b 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -764,6 +764,7 @@ rec {
 
       `inheritFunctionArgs` (default to `true`)
       : Whether to inherit `__functionArgs` from the base build helper.
+        Set `inheritFunctionArgs` to `false` when `extendDrvArgs`'s `args` set pattern does not contain an ellipsis.
 
       `transformDrv` (default to `lib.id`)
       : Function to apply to the result derivation.
