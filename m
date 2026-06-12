From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taler-wallet-core: clean up nodeSources
Date: Fri, 12 Jun 2026 12:35:28 +0000
Message-ID: <531025.patch.89ce1ed5567a@nixpkgs.nixlore.dev>
In-Reply-To: <531025@nixpkgs.nixlore.dev>
References: <531025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531025/commits/89ce1ed5567a52fb774cfeb2ead607c8168b1d67
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taler-wallet-core/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
index 7b38c18ffb3e..524e16a030f6 100644
--- a/pkgs/by-name/ta/taler-wallet-core/package.nix
+++ b/pkgs/by-name/ta/taler-wallet-core/package.nix
@@ -17,9 +17,7 @@
   zip,
 }:
 let
-  nodeSources = (srcOnly nodejs-slim_24).overrideAttrs {
-    outputChecks = { };
-  };
+  nodeSources = srcOnly nodejs-slim_24;
   pnpm' = pnpm_11.override { nodejs-slim = nodejs-slim_24; };
   esbuild' = esbuild.override {
     buildGoModule =
