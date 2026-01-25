From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ly: add yiyu as maintainer
Date: Sun, 25 Jan 2026 21:40:20 +0000
Message-ID: <483770.patch.c00f9638d5af@nixpkgs.nixlore.dev>
In-Reply-To: <483770@nixpkgs.nixlore.dev>
References: <483770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483770/commits/c00f9638d5affb77842e98a636c1224d7d67a3f1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/ly/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
index 76f57db43fc7..5119ca1660ad 100644
--- a/pkgs/by-name/ly/ly/package.nix
+++ b/pkgs/by-name/ly/ly/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://codeberg.org/fairyglade/ly";
     license = lib.licenses.wtfpl;
     mainProgram = "ly";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ yiyu ];
     platforms = lib.platforms.unix;
   };
 })
