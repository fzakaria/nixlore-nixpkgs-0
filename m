From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nebula: add herbetom as maintainer
Date: Sat, 07 Feb 2026 17:10:11 +0000
Message-ID: <488013.patch.c112d0f59ae7@nixpkgs.nixlore.dev>
In-Reply-To: <488013@nixpkgs.nixlore.dev>
References: <488013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488013/commits/c112d0f59ae793fd98a9fa803a2f9762d1757c66
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f4a70e52a711d62f5a73b5ed1ec7f4d1e7968bc0)
---
 pkgs/by-name/ne/nebula/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/nebula/package.nix b/pkgs/by-name/ne/nebula/package.nix
index 6da5b357363e..97cf1b39c220 100644
--- a/pkgs/by-name/ne/nebula/package.nix
+++ b/pkgs/by-name/ne/nebula/package.nix
@@ -79,6 +79,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       Br1ght0ne
+      herbetom
       numinit
     ];
   };
