From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adhammer: 1.5.2 -> 1.6.1
Date: Sat, 21 Nov 2026 19:29:22 +0000
Message-ID: <591432.patch.b3ad33160980@nixpkgs.nixlore.dev>
In-Reply-To: <591432@nixpkgs.nixlore.dev>
References: <591432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591432/commits/b3ad331609801fa8b32fd7f472f6ca516f0706ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adhammer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adhammer/package.nix b/pkgs/by-name/ad/adhammer/package.nix
index cf0be9feac8f..5240f74b703a 100644
--- a/pkgs/by-name/ad/adhammer/package.nix
+++ b/pkgs/by-name/ad/adhammer/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "adhammer";
-  version = "1.5.2";
+  version = "1.6.1";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "icedracon";
     repo = "adhammer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/k2zdHBUysKopRcl34KOo7QlJu35aD+cv1Aza1XOAkE=";
+    hash = "sha256-mctpdd1vMCn70e6qAZUHfMPpAT+cjTk2eeTkuUvyqsQ=";
   };
 
-  cargoHash = "sha256-H2wlwVPTEH7E6TT/J54IenxUoLedaBG1kkF3ebioBc8=";
+  cargoHash = "sha256-+RSdqPXXz9ho+hgmYjAlonxA064X5y6r9swu4U8RJQE=";
 
   nativeBuildInputs = [
     pkg-config
