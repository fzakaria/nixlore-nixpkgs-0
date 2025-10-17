From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] freeorion: add maintainer iedame
Date: Fri, 17 Oct 2025 06:12:10 +0000
Message-ID: <452834.patch.60279d3bc8de@nixpkgs.nixlore.dev>
In-Reply-To: <452834@nixpkgs.nixlore.dev>
References: <452834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452834/commits/60279d3bc8def4053ed95c6a6cd70a7243a5fd7b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeorion/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freeorion/package.nix b/pkgs/by-name/fr/freeorion/package.nix
index 8e33e5d72d69..b825fa1cde31 100644
--- a/pkgs/by-name/fr/freeorion/package.nix
+++ b/pkgs/by-name/fr/freeorion/package.nix
@@ -89,6 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
       cc-by-sa-30
     ];
     platforms = platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
   };
 })
