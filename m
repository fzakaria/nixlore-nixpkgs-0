From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shopify-cli: use node 26
Date: Sun, 01 Nov 2026 16:48:35 +0000
Message-ID: <581827.patch.dc42a3570996@nixpkgs.nixlore.dev>
In-Reply-To: <581827@nixpkgs.nixlore.dev>
References: <581827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581827/commits/dc42a35709969c1db82ae41e572d1ca90543db0a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Node 22 will be removed soon as it will go end-of-life during release 26.11.

Upstream pins node 26.
---
 pkgs/by-name/sh/shopify-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shopify-cli/package.nix b/pkgs/by-name/sh/shopify-cli/package.nix
index 50fc3e1aef07..45e384e4682e 100644
--- a/pkgs/by-name/sh/shopify-cli/package.nix
+++ b/pkgs/by-name/sh/shopify-cli/package.nix
@@ -6,7 +6,7 @@
   pnpmConfigHook,
   pnpm_10,
   faketty,
-  nodejs-slim_22,
+  nodejs-slim_26,
   versionCheckHook,
   makeBinaryWrapper,
   nix-update-script,
@@ -14,7 +14,7 @@
 let
   pnpm = pnpm_10;
 
-  nodejs-slim = nodejs-slim_22;
+  nodejs-slim = nodejs-slim_26;
   pnpm' = pnpm.override { inherit nodejs-slim; };
 in
 stdenv.mkDerivation (finalAttrs: {
