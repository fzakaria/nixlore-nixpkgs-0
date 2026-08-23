From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raycast: remove inactive maintainer
Date: Sun, 23 Aug 2026 23:33:57 +0000
Message-ID: <555898.patch.9b0fc739b23d@nixpkgs.nixlore.dev>
In-Reply-To: <555898@nixpkgs.nixlore.dev>
References: <555898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555898/commits/9b0fc739b23dc98a4f74b3037d770a2e29a20953
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last nixpkgs interaction for jakecleary was on 2026-03-18:
https://github.com/NixOS/nixpkgs/pull/466889#issuecomment-4085984698
---
 pkgs/by-name/ra/raycast/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
index 6113908e4aec..ed35a7a187f5 100644
--- a/pkgs/by-name/ra/raycast/package.nix
+++ b/pkgs/by-name/ra/raycast/package.nix
@@ -68,7 +68,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       lovesegfault
       stepbrobd
       _4evy
-      jakecleary
     ];
     platforms = [
       "aarch64-darwin"
