From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] wuffs: drop RossSmtyh from maintainers
Date: Sun, 31 May 2026 03:18:21 +0000
Message-ID: <526206.patch.2d6a1ab28953@nixpkgs.nixlore.dev>
In-Reply-To: <526206@nixpkgs.nixlore.dev>
References: <526206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526206/commits/2d6a1ab28953ccf2f3ad5f9881788c1e3a52477b
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wu/wuffs/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/wu/wuffs/package.nix b/pkgs/by-name/wu/wuffs/package.nix
index b297fac4ac73..525c00ecf30c 100644
--- a/pkgs/by-name/wu/wuffs/package.nix
+++ b/pkgs/by-name/wu/wuffs/package.nix
@@ -80,8 +80,7 @@ buildGoModule (finalAttrs: {
       mit
       asl20
     ];
-    maintainers = with lib.maintainers; [
-      RossSmyth
+    maintainers = [
     ];
   };
 })
