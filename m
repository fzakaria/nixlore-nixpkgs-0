From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: 2.11.4 -> 2.11.6
Date: Thu, 01 Oct 2026 12:48:58 +0000
Message-ID: <569020.patch.26bb100219b1@nixpkgs.nixlore.dev>
In-Reply-To: <569020@nixpkgs.nixlore.dev>
References: <569020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569020/commits/26bb100219b148fcdf2aa65272e1e31eae5063b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caddy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index 0f544a4b22e9..499e4b30b490 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -14,7 +14,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "caddy";
-  version = "2.11.4";
+  version = "2.11.6";
 
   __structuredAttrs = true;
 
@@ -23,10 +23,10 @@ buildGoModule (finalAttrs: {
     repo = "caddy";
     tag = "v${finalAttrs.version}";
     # remember to update hashes for `dist` and `plugins` test!
-    hash = "sha256-wzk8KRZfDCbbjRlBwkoKAoMjOhV4xF3yuXUueqtl1xM=";
+    hash = "sha256-AvItXV37XL+chgubNpfv9kvfbcQ8UzxcvS5rIrATXDw=";
   };
 
-  vendorHash = "sha256-2GwSM7EKN9GwN6kte7CekpXIJ0vzHhhsnrs3TC6vTW4=";
+  vendorHash = "sha256-RRaUAZzxCu+LQGU6pHZi5mVfj6tJC9WpOFRzH6MNVus=";
 
   ldflags = [
     "-s"
