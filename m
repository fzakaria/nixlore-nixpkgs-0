From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bark-wallet: 0.8.1 -> 0.9.0
Date: Tue, 01 Dec 2026 21:47:33 +0000
Message-ID: <596295.patch.1716a45d4de4@nixpkgs.nixlore.dev>
In-Reply-To: <596295@nixpkgs.nixlore.dev>
References: <596295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596295/commits/1716a45d4de44c65dc8fd8a49745ba12c708b6b5
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bark-wallet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bark-wallet/package.nix b/pkgs/by-name/ba/bark-wallet/package.nix
index a54445730c2e..102b4ae21918 100644
--- a/pkgs/by-name/ba/bark-wallet/package.nix
+++ b/pkgs/by-name/ba/bark-wallet/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bark-wallet";
-  version = "0.8.1";
+  version = "0.9.0";
 
   __structuredAttrs = true;
 
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ark-bitcoin";
     repo = "bark";
     tag = "bark-${finalAttrs.version}";
-    hash = "sha256-Pok3NkMZNyv6AoyVJHPt21lQ+8rB7BDk92NEzexnpqw=";
+    hash = "sha256-o+FEOcCKVFS4dvHPPOro9i7Vg2g3ZLhJ3BRWXvLL3e0=";
   };
 
-  cargoHash = "sha256-t+OoOT0qotPQ6AtK8K4cVl2ASnKIIvgsCx2y62BzeuU=";
+  cargoHash = "sha256-3xvM+piQl0WA3OdlB2qIHrNFCM+YXGE+1LhmJMUQi8U=";
 
   cargoBuildFlags = [
     "--package=bark-cli"
