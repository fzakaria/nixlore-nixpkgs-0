From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/42] intiface-central: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:29 +0000
Message-ID: <574150.patch.6b5bf740ef63@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/6b5bf740ef632d407b84dcfbb54e2780bc79cdc0
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/in/intiface-central/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/in/intiface-central/package.nix b/pkgs/by-name/in/intiface-central/package.nix
index 258e1472cec2..f5d09dc50694 100644
--- a/pkgs/by-name/in/intiface-central/package.nix
+++ b/pkgs/by-name/in/intiface-central/package.nix
@@ -155,6 +155,7 @@ flutter347.buildFlutterApplication {
 
   postInstall = ''
     install -Dm644 $out/app/intiface-central/data/flutter_assets/assets/icons/intiface_central_icon.png $out/share/icons/hicolor/512x512/apps/intiface-central.png
+    install -Dm644 linux/com.nonpolynomial.intiface_central.metainfo.xml -t $out/share/metainfo
   '';
 
   desktopItems = [
