From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mu: 1.14.2 -> 1.14.3
Date: Sun, 09 Aug 2026 13:42:22 +0000
Message-ID: <550792.patch.60aa73e5db89@nixpkgs.nixlore.dev>
In-Reply-To: <550792@nixpkgs.nixlore.dev>
References: <550792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550792/commits/60aa73e5db89155e3a0fbff3e5edc44e4e58ef82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mu/package.nix b/pkgs/by-name/mu/mu/package.nix
index 0187936e152d..3758f9ed5345 100644
--- a/pkgs/by-name/mu/mu/package.nix
+++ b/pkgs/by-name/mu/mu/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mu";
-  version = "1.14.2";
+  version = "1.14.3";
 
   outputs = [
     "out"
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "djcb";
     repo = "mu";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0svY7XhhimIgsYUbHcNT4OCmpmhE4otRxqoasABEIA4=";
+    hash = "sha256-nDAtegMqKsUiKLQuTY7clFh2oBeW0OrG7LY1yeIW+R4=";
   };
 
   postPatch = ''
