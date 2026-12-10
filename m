From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/33] tix: remove myself from maintainership
Date: Thu, 10 Dec 2026 06:41:47 +0000
Message-ID: <600188.patch.02061ecc0112@nixpkgs.nixlore.dev>
In-Reply-To: <600188@nixpkgs.nixlore.dev>
References: <600188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600188/commits/02061ecc01127d26429b272b7c484682d10b3615
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9c83a0c56833d8f5860897c9fe967124cf039ed1)
---
 pkgs/by-name/ti/tix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tix/package.nix b/pkgs/by-name/ti/tix/package.nix
index 2ac5bc95cf7a..f5d390771f68 100644
--- a/pkgs/by-name/ti/tix/package.nix
+++ b/pkgs/by-name/ti/tix/package.nix
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Nix type checker/lsp";
     homepage = "https://github.com/JRMurr/tix";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ drupol ];
+    maintainers = [ ];
     mainProgram = "tix";
   };
 })
