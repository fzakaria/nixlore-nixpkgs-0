From: "EndCredits" <admin@endcredits.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] last: add support for building on aarch64 darwin platform
Date: Wed, 20 May 2026 11:55:20 +0000
Message-ID: <522213.patch.fa7e2ed6065e@nixpkgs.nixlore.dev>
In-Reply-To: <522213@nixpkgs.nixlore.dev>
References: <522213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522213/commits/fa7e2ed6065e55c2a17c52f45b478ef975a8bf3f
X-GitHub-Login: EndCredits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 * Test: build and run all basic commands

Signed-off-by: EndCredits <admin@endcredits.cc>
---
 pkgs/by-name/la/last/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/last/package.nix b/pkgs/by-name/la/last/package.nix
index 07d3344b5b12..82f6dc73ac7e 100644
--- a/pkgs/by-name/la/last/package.nix
+++ b/pkgs/by-name/la/last/package.nix
@@ -43,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/mcfrith/last";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ jbedo ];
-    platforms = lib.platforms.x86_64;
+    platforms = lib.platforms.x86_64 ++ [ "aarch64-darwin" ];
   };
 })
