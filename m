From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skyemu: comply with freedesktop icon specification
Date: Tue, 17 Feb 2026 22:06:42 +0000
Message-ID: <491528.patch.f86f41f183c1@nixpkgs.nixlore.dev>
In-Reply-To: <491528@nixpkgs.nixlore.dev>
References: <491528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491528/commits/f86f41f183c1327190c08600fb8ec40727e5326c
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skyemu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sk/skyemu/package.nix b/pkgs/by-name/sk/skyemu/package.nix
index e4d13f1a453b..38c4a8ccd91c 100644
--- a/pkgs/by-name/sk/skyemu/package.nix
+++ b/pkgs/by-name/sk/skyemu/package.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    install -Dm644 $src/src/resources/icons/icon.png $out/share/pixmaps/skyemu.png
+    install -Dm644 $src/src/resources/icons/icon.png $out/share/icons/hicolor/2048x2048/apps/skyemu.png
   '';
 
   meta = {
