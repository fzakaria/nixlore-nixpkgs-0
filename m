From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tup: clarify license
Date: Wed, 03 Jun 2026 10:33:40 +0000
Message-ID: <527507.patch.14f093082b0d@nixpkgs.nixlore.dev>
In-Reply-To: <527507@nixpkgs.nixlore.dev>
References: <527507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527507/commits/14f093082b0de2644c540e768232703b74c99da4
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

example: https://github.com/gittup/tup/blob/2867b66e7105d432dce2609538117c1e6910bc73/src/tup/tupid_list.c#L8-L9
---
 pkgs/by-name/tu/tup/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tup/package.nix b/pkgs/by-name/tu/tup/package.nix
index 53f7c47c8c0f..0cc063b113d8 100644
--- a/pkgs/by-name/tu/tup/package.nix
+++ b/pkgs/by-name/tu/tup/package.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
       your project rather than on your build system.
     '';
     homepage = "https://gittup.org/tup/";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
   };
