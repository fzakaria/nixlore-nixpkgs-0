From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prusa-slicer: remove icons from not spec-compliant location
Date: Thu, 12 Mar 2026 19:24:36 +0000
Message-ID: <499351.patch.18b2e98cec2a@nixpkgs.nixlore.dev>
In-Reply-To: <499351@nixpkgs.nixlore.dev>
References: <499351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499351/commits/18b2e98cec2a53067f4b1518ff9ff582aa4ee615
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prusa-slicer/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/pr/prusa-slicer/package.nix b/pkgs/by-name/pr/prusa-slicer/package.nix
index ef23c31a461b..39e2840dcf07 100644
--- a/pkgs/by-name/pr/prusa-slicer/package.nix
+++ b/pkgs/by-name/pr/prusa-slicer/package.nix
@@ -203,10 +203,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     mkdir -p "$out/lib"
     mv -v $out/bin/*.* $out/lib/
 
-    mkdir -p "$out/share/pixmaps/"
-    ln -s "$out/share/PrusaSlicer/icons/PrusaSlicer.png" "$out/share/pixmaps/PrusaSlicer.png"
-    ln -s "$out/share/PrusaSlicer/icons/PrusaSlicer-gcodeviewer_192px.png" "$out/share/pixmaps/PrusaSlicer-gcodeviewer.png"
-
     mkdir -p "$out"/share/mime/packages
     cat << EOF > "$out"/share/mime/packages/prusa-gcode-viewer.xml
     <?xml version="1.0" encoding="UTF-8"?>
