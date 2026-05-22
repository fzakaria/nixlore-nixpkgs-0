From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/42] plezy: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:27 +0000
Message-ID: <522846.patch.dfa57120690b@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/dfa57120690b381a73c28a3bea861bd5da3118a0
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plezy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
index 7bd849f6fde2..0f5494a2386c 100644
--- a/pkgs/by-name/pl/plezy/package.nix
+++ b/pkgs/by-name/pl/plezy/package.nix
@@ -123,7 +123,7 @@ let
       install -Dm644 assets/plezy.png $out/share/icons/hicolor/128x128/apps/plezy.png
       for size in 16 24 32 48 64 256 512; do
         mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
-        convert assets/plezy.png -resize ''${size}x''${size} $out/share/icons/hicolor/''${size}x''${size}/apps/plezy.png
+        magick assets/plezy.png -resize ''${size}x''${size} $out/share/icons/hicolor/''${size}x''${size}/apps/plezy.png
       done
     '';
 
