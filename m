From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytdownloader: move icon to spec-compliant location
Date: Fri, 27 Feb 2026 23:02:29 +0000
Message-ID: <495020.patch.0d19db6ea9a0@nixpkgs.nixlore.dev>
In-Reply-To: <495020@nixpkgs.nixlore.dev>
References: <495020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495020/commits/0d19db6ea9a0b71b3883fa64deb8ac22b99a0576
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytdownloader/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/yt/ytdownloader/package.nix b/pkgs/by-name/yt/ytdownloader/package.nix
index 341edc43421e..e84b12db4615 100644
--- a/pkgs/by-name/yt/ytdownloader/package.nix
+++ b/pkgs/by-name/yt/ytdownloader/package.nix
@@ -70,7 +70,7 @@ buildNpmPackage rec {
         --add-flags $out/lib/node_modules/ytdownloader/main.js \
         --prefix PATH : ${lib.makeBinPath [ ffmpeg-headless ]}
 
-    install -Dm444 assets/images/icon.png $out/share/pixmaps/ytdownloader.png
+    install -Dm444 assets/images/icon.png $out/share/icons/hicolor/512x512/apps/ytdownloader.png
   '';
 
   meta = {
