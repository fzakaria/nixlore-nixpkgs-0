From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biblesync: add mBornand as maintainer
Date: Thu, 05 Nov 2026 09:52:17 +0000
Message-ID: <583544.patch.c2300947512a@nixpkgs.nixlore.dev>
In-Reply-To: <583544@nixpkgs.nixlore.dev>
References: <583544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583544/commits/c2300947512afd9d0261eebde87820573908e4be
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biblesync/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/biblesync/package.nix b/pkgs/by-name/bi/biblesync/package.nix
index 3c8948f7977f..48df3fc9b93f 100644
--- a/pkgs/by-name/bi/biblesync/package.nix
+++ b/pkgs/by-name/bi/biblesync/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
       navigation, and handling of incoming packets.
     '';
     license = lib.licenses.publicDomain;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ mBornand ];
     platforms = lib.platforms.all;
   };
 })
