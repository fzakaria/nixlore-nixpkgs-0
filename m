From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsapp-electron: move icon to spec-compliant location
Date: Tue, 17 Feb 2026 03:59:56 +0000
Message-ID: <491268.patch.47ceb69c1047@nixpkgs.nixlore.dev>
In-Reply-To: <491268@nixpkgs.nixlore.dev>
References: <491268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491268/commits/47ceb69c1047be54eac989d4590a40613820a19d
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatsapp-electron/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whatsapp-electron/package.nix b/pkgs/by-name/wh/whatsapp-electron/package.nix
index 53bf250488d3..d06527c789ba 100644
--- a/pkgs/by-name/wh/whatsapp-electron/package.nix
+++ b/pkgs/by-name/wh/whatsapp-electron/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p "$out/share/whatsapp-electron"
     cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/whatsapp-electron"
 
-    install -D assets/whatsapp-icon-512x512.png $out/share/pixmaps/whatsapp.png
+    install -D assets/whatsapp-icon-512x512.png $out/share/icons/hicolor/512x512/apps/whatsapp.png
     install -D assets/whatsapp-icon-512x512.svg $out/share/icons/hicolor/scalable/apps/whatsapp.svg
     runHook postInstall
   '';
