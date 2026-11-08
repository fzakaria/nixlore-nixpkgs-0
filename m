From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xdelta: add samirbgno as maintainer
Date: Sun, 08 Nov 2026 21:18:06 +0000
Message-ID: <585119.patch.767503adaa3d@nixpkgs.nixlore.dev>
In-Reply-To: <585119@nixpkgs.nixlore.dev>
References: <585119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585119/commits/767503adaa3d34c979dde806eca14c3d08ba56bd
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdelta/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xd/xdelta/package.nix b/pkgs/by-name/xd/xdelta/package.nix
index 37885604a1cf..7ad8fda149e4 100644
--- a/pkgs/by-name/xd/xdelta/package.nix
+++ b/pkgs/by-name/xd/xdelta/package.nix
@@ -53,5 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     mainProgram = "xdelta3";
     platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ samirbgno ];
   };
 })
