From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bruno-bin: 4.3.0 -> 4.4.0
Date: Mon, 30 Nov 2026 03:35:39 +0000
Message-ID: <595350.patch.a944bb942728@nixpkgs.nixlore.dev>
In-Reply-To: <595350@nixpkgs.nixlore.dev>
References: <595350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595350/commits/a944bb94272864acfc54895178b470ca6034192a
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/usebruno/bruno/releases/tag/v4.4.0
---
 pkgs/by-name/br/bruno-bin/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/br/bruno-bin/package.nix b/pkgs/by-name/br/bruno-bin/package.nix
index 1ceadf7d4189..f63980659f21 100644
--- a/pkgs/by-name/br/bruno-bin/package.nix
+++ b/pkgs/by-name/br/bruno-bin/package.nix
@@ -13,20 +13,20 @@
 
 let
   pname = "bruno-bin";
-  version = "4.3.0";
+  version = "4.4.0";
 
   sources = {
     x86_64-linux = {
       url = "https://github.com/usebruno/bruno/releases/download/v${version}/bruno_${version}_x86_64_linux.AppImage";
-      hash = "sha256-PDhrEAf2bYdcNKKlAgY/utZcZuN0CaMW6+UYeIsegLs=";
+      hash = "sha256-Sfmy5cVSo3UizK4kC/IruXgyEyFuOxlil1IoCOuxkfk=";
     };
     aarch64-linux = {
       url = "https://github.com/usebruno/bruno/releases/download/v${version}/bruno_${version}_arm64_linux.AppImage";
-      hash = "sha256-YEjDrrdmB8cd91WN7qg8/vnTPPJKY9qefFJoqxnRNGk=";
+      hash = "sha256-JKFiYiwDUfegDyKgXqqg9ORK9S31+MjgfUd/oQhjN6A=";
     };
     aarch64-darwin = {
       url = "https://github.com/usebruno/bruno/releases/download/v${version}/bruno_${version}_arm64_mac.zip";
-      hash = "sha256-jYenwh9cRyPSaXXBEEJZLVv1A+Hch6pbup6AZ+VR0tw=";
+      hash = "sha256-0tA5t4vZ9/OvYVxjaxbtDzp3uAcRZQFAQ8RtMCpdKJ4=";
     };
   };
 
@@ -88,7 +88,7 @@ let
 
       install -Dm444 ${finalAttrs.contents}/bruno.desktop $out/share/applications/bruno-bin.desktop
       substituteInPlace $out/share/applications/bruno-bin.desktop \
-        --replace-fail 'Exec=AppRun --no-sandbox' 'Exec=bruno-bin' \
+        --replace-fail 'Exec=AppRun' 'Exec=bruno-bin' \
         --replace-fail 'Icon=bruno' 'Icon=bruno-bin'
 
       for icon in ${finalAttrs.contents}/usr/share/icons/hicolor/*/apps/bruno.png; do
