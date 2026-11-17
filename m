From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyspotify: 0.5.2 -> 0.6.1
Date: Tue, 17 Nov 2026 18:31:51 +0000
Message-ID: <589606.patch.202b7c1539d2@nixpkgs.nixlore.dev>
In-Reply-To: <589606@nixpkgs.nixlore.dev>
References: <589606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589606/commits/202b7c1539d262e41cdc7dbf32d2f9bbc9ff695f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyspotify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lazyspotify/package.nix b/pkgs/by-name/la/lazyspotify/package.nix
index 3ef806af08c2..d54858dc84f3 100644
--- a/pkgs/by-name/la/lazyspotify/package.nix
+++ b/pkgs/by-name/la/lazyspotify/package.nix
@@ -8,7 +8,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lazyspotify";
-  version = "0.5.2";
+  version = "0.6.1";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "dubeyKartikay";
     repo = "lazyspotify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P7Zon1O3YlD6Rga53DJA0Dap7qAcj8G6RaBi/3XWjAI=";
+    hash = "sha256-HLmaWIRYBJ5ErugKbg7ndW7Pf5Dozh6K1J2lSP8rTvE=";
   };
 
   vendorHash = "sha256-Axdt3/3ZOZY9Z5VUI6Wh77oIREOO26ODMyEgtscTmn8=";
