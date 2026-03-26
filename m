From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gtkgreet: correct license
Date: Thu, 26 Mar 2026 20:36:16 +0000
Message-ID: <503844.patch.20c0861f8fe5@nixpkgs.nixlore.dev>
In-Reply-To: <503844@nixpkgs.nixlore.dev>
References: <503844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503844/commits/20c0861f8fe518ffed2d4e539d16ecbfba5d1054
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.sr.ht/~kennylevinsen/gtkgreet/tree/ac3f9ec05ee2fdd116081869b808a429538816a5/item/meson.build#L5
---
 pkgs/by-name/gt/gtkgreet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gt/gtkgreet/package.nix b/pkgs/by-name/gt/gtkgreet/package.nix
index 6156e3ee8f41..dad670c71fe9 100644
--- a/pkgs/by-name/gt/gtkgreet/package.nix
+++ b/pkgs/by-name/gt/gtkgreet/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "GTK based greeter for greetd, to be run under cage or similar";
     homepage = "https://git.sr.ht/~kennylevinsen/gtkgreet";
-    license = lib.licenses.gpl3Plus;
+    license = lib.licenses.gpl3Only;
     maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "gtkgreet";
