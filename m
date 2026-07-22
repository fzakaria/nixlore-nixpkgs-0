From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rounded-mgenplus: add shadowrz to maintainers
Date: Wed, 22 Jul 2026 02:29:05 +0000
Message-ID: <544411.patch.a91423266a9f@nixpkgs.nixlore.dev>
In-Reply-To: <544411@nixpkgs.nixlore.dev>
References: <544411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544411/commits/a91423266a9f2186cd70436b0be67105a85e3417
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rounded-mgenplus/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rounded-mgenplus/package.nix b/pkgs/by-name/ro/rounded-mgenplus/package.nix
index d8e909f61bf2..21f5aaefb640 100644
--- a/pkgs/by-name/ro/rounded-mgenplus/package.nix
+++ b/pkgs/by-name/ro/rounded-mgenplus/package.nix
@@ -30,6 +30,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "http://jikasei.me/font/rounded-mgenplus/";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ mnacamura ];
+    maintainers = with lib.maintainers; [
+      mnacamura
+      shadowrz
+    ];
   };
 })
