From: "betalars" <contact@betalars.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] adding advaita icons to resolve missing icons
Date: Mon, 29 Sep 2025 17:56:24 +0000
Message-ID: <447250.patch.4c5f933d43d8@nixpkgs.nixlore.dev>
In-Reply-To: <447250@nixpkgs.nixlore.dev>
References: <447250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447250/commits/4c5f933d43d8d256bc790b37cfcc82089c6f07cd
X-GitHub-Login: betalars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/inkscape/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 3bb56a1eab85..026e34ad7004 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -160,6 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     librevenge
     librsvg # for loading icons
+    adwaita-icon-theme # prevent missing icons
     libsigcxx
     libvisio
     libwpg
