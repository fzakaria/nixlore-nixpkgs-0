From: "Xinyang Li" <lixinyang411@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rsshub: remove Guanran928 as maintainer; add xinyangli as maintainer
Date: Wed, 19 Nov 2025 19:20:23 +0000
Message-ID: <463265.patch.8d6034b60955@nixpkgs.nixlore.dev>
In-Reply-To: <463265@nixpkgs.nixlore.dev>
References: <463265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463265/commits/8d6034b60955bd444c1c2e89816ba21fad600271
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsshub/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
index 1abd7333af99..3475b36e995f 100644
--- a/pkgs/by-name/rs/rsshub/package.nix
+++ b/pkgs/by-name/rs/rsshub/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://docs.rsshub.app";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ Guanran928 ];
+    maintainers = with lib.maintainers; [ xinyangli ];
     mainProgram = "rsshub";
     platforms = lib.platforms.all;
   };
