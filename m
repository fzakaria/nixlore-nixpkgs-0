From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ircd-hybrid: add license
Date: Tue, 08 Sep 2026 19:04:40 +0000
Message-ID: <561380.patch.7441a17ab7f4@nixpkgs.nixlore.dev>
In-Reply-To: <561380@nixpkgs.nixlore.dev>
References: <561380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561380/commits/7441a17ab7f4d70bb22d9b73c5084f51845e5dcc
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/ircd-hybrid/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ir/ircd-hybrid/package.nix b/pkgs/by-name/ir/ircd-hybrid/package.nix
index ba5626b7179e..aa06cfd4abd0 100644
--- a/pkgs/by-name/ir/ircd-hybrid/package.nix
+++ b/pkgs/by-name/ir/ircd-hybrid/package.nix
@@ -39,5 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ tbutter ];
     platforms = lib.platforms.unix;
     homepage = "https://www.ircd-hybrid.org/";
+    license = lib.licenses.gpl2Plus;
   };
 })
