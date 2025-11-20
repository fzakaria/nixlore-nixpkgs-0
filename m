From: "zerone-coder" <danielppanighel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] solarus: add zerone-coder as maintainer
Date: Thu, 20 Nov 2025 14:30:01 +0000
Message-ID: <463496.patch.3641d7587295@nixpkgs.nixlore.dev>
In-Reply-To: <463496@nixpkgs.nixlore.dev>
References: <463496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463496/commits/3641d758729517d4d1a14d3a54d528b73feffb4d
X-GitHub-Login: zerone-coder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solarus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/solarus/package.nix b/pkgs/by-name/so/solarus/package.nix
index 4afe8ff29cd3..e658d9d0e5b2 100644
--- a/pkgs/by-name/so/solarus/package.nix
+++ b/pkgs/by-name/so/solarus/package.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
       cc-by-sa-30
       cc-by-sa-40
     ];
-    maintainers = with lib.maintainers; [ marcin-serwin ];
+    maintainers = with lib.maintainers; [ marcin-serwin zerone-coder ];
     platforms = lib.platforms.linux;
     # added zerone-coder as maintainer
   };
