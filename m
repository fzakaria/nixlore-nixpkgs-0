From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spaghettikart: comply with freedesktop icon specification
Date: Tue, 17 Feb 2026 22:56:53 +0000
Message-ID: <491539.patch.37a866bf18df@nixpkgs.nixlore.dev>
In-Reply-To: <491539@nixpkgs.nixlore.dev>
References: <491539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491539/commits/37a866bf18dfd1c3fb7684d680c2bdbe0a1b77cf
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spaghettikart/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spaghettikart/package.nix b/pkgs/by-name/sp/spaghettikart/package.nix
index 409e1758a667..b65b5372f7f5 100644
--- a/pkgs/by-name/sp/spaghettikart/package.nix
+++ b/pkgs/by-name/sp/spaghettikart/package.nix
@@ -252,7 +252,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r ../yamls $out/share/spaghettikart/
     cp -r ../meta $out/share/spaghettikart/
     install -Dm644 -t $out/share/spaghettikart {spaghetti.o2r,config.yml,gamecontrollerdb.txt}
-    install -Dm644 ../icon.png $out/share/pixmaps/spaghettikart.png
+    install -Dm644 ../icon.png $out/share/icons/hicolor/256x256/apps/spaghettikart.png
     install -Dm644 -t $out/share/licenses/spaghettikart/libgfxd ${libgfxd}/LICENSE
     install -Dm644 -t $out/share/licenses/spaghettikart/libultraship ../libultraship/LICENSE
     install -Dm644 -t $out/share/licenses/spaghettikart/thread_pool ${thread_pool}/LICENSE.txt
