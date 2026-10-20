From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiredtiger: add riscv64-linux support
Date: Tue, 20 Oct 2026 13:55:37 +0000
Message-ID: <576417.patch.dcc2dad49342@nixpkgs.nixlore.dev>
In-Reply-To: <576417@nixpkgs.nixlore.dev>
References: <576417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576417/commits/dcc2dad49342ffa51385a9450b00a078bd70ee76
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiredtiger/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wiredtiger/package.nix b/pkgs/by-name/wi/wiredtiger/package.nix
index def3c54cbb56..cf63d5449226 100644
--- a/pkgs/by-name/wi/wiredtiger/package.nix
+++ b/pkgs/by-name/wi/wiredtiger/package.nix
@@ -56,6 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2Only
       gpl3Only
     ];
-    platforms = lib.intersectLists lib.platforms.unix lib.platforms.x86_64;
+    platforms = lib.platforms.unix;
   };
 })
