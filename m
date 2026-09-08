From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dadadodo: add license
Date: Tue, 08 Sep 2026 18:03:21 +0000
Message-ID: <561349.patch.decb89bad988@nixpkgs.nixlore.dev>
In-Reply-To: <561349@nixpkgs.nixlore.dev>
References: <561349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561349/commits/decb89bad988dd3e7925b9acbde3bae6300e85c9
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dadadodo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/da/dadadodo/package.nix b/pkgs/by-name/da/dadadodo/package.nix
index e00b1799f340..1c67814b7fa9 100644
--- a/pkgs/by-name/da/dadadodo/package.nix
+++ b/pkgs/by-name/da/dadadodo/package.nix
@@ -28,5 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://www.jwz.org/dadadodo";
     maintainers = with lib.maintainers; [ pSub ];
     platforms = lib.platforms.all;
+    license = lib.licenses.hpndSellVariant;
   };
 })
