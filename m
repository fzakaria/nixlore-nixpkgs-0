From: "Fugi" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joplin-desktop: explicitly add darwin to platforms
Date: Mon, 29 Sep 2025 16:48:57 +0000
Message-ID: <447231.patch.65dd3d27fbc8@nixpkgs.nixlore.dev>
In-Reply-To: <447231@nixpkgs.nixlore.dev>
References: <447231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447231/commits/65dd3d27fbc8bbedf2bc1fcdc885653dd0cf6810
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joplin-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index c10240aef404..8c90b9572407 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -237,6 +237,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [
       fugi
     ];
-    inherit (electron.meta) platforms;
+    platforms = electron.meta.platforms ++ lib.platforms.darwin;
   };
 })
