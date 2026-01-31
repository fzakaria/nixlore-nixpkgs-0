From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ding: move icon to spec-compliant location
Date: Sat, 31 Jan 2026 22:42:59 +0000
Message-ID: <485760.patch.b59651139c93@nixpkgs.nixlore.dev>
In-Reply-To: <485760@nixpkgs.nixlore.dev>
References: <485760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485760/commits/b59651139c9365bf96368560c1041cf1bfe2b2c1
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ding/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/ding/default.nix b/pkgs/applications/misc/ding/default.nix
index 728293c004a2..c2d4bb66f2f0 100644
--- a/pkgs/applications/misc/ding/default.nix
+++ b/pkgs/applications/misc/ding/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/dict
     mkdir -p $out/share/man/man1
     mkdir -p $out/share/applications
-    mkdir -p $out/share/pixmaps
+    mkdir -p $out/share/icons/hicolor/32x32/apps
 
     for f in ding ding.1; do
       sed -i "s@/usr/share@$out/share@g" "$f"
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     cp -v ding $out/bin/
     cp -v de-en.txt $out/share/dict/
     cp -v ding.1 $out/share/man/man1/
-    cp -v ding.png $out/share/pixmaps/
+    cp -v ding.png $out/share/icons/hicolor/32x32/apps
     cp -v ding.desktop $out/share/applications/
 
     wrapProgram $out/bin/ding --prefix PATH : ${
