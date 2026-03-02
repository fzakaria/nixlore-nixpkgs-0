From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jamesdsp: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 21:29:29 +0000
Message-ID: <495974.patch.766715bcb74f@nixpkgs.nixlore.dev>
In-Reply-To: <495974@nixpkgs.nixlore.dev>
References: <495974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495974/commits/766715bcb74fa100822127e05cf72612e283873f
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jamesdsp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jamesdsp/package.nix b/pkgs/by-name/ja/jamesdsp/package.nix
index 6d7408c76ead..da668c36f11d 100644
--- a/pkgs/by-name/ja/jamesdsp/package.nix
+++ b/pkgs/by-name/ja/jamesdsp/package.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    install -D resources/icons/icon.png $out/share/pixmaps/jamesdsp.png
+    install -D resources/icons/icon.png $out/share/icons/hicolor/512x512/apps/jamesdsp.png
     install -D resources/icons/icon.svg $out/share/icons/hicolor/scalable/apps/jamesdsp.svg
   '';
 
