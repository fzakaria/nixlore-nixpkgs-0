From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cubiomes-viewer: move icon to spec-compliant location
Date: Sat, 21 Feb 2026 11:44:35 +0000
Message-ID: <492732.patch.e21b1859521a@nixpkgs.nixlore.dev>
In-Reply-To: <492732@nixpkgs.nixlore.dev>
References: <492732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492732/commits/e21b1859521af5efc28d4577b1965985d515a581
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cubiomes-viewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cubiomes-viewer/package.nix b/pkgs/by-name/cu/cubiomes-viewer/package.nix
index 1978424fedf1..60d2088defae 100644
--- a/pkgs/by-name/cu/cubiomes-viewer/package.nix
+++ b/pkgs/by-name/cu/cubiomes-viewer/package.nix
@@ -52,8 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
         ''
           cp cubiomes-viewer $out/bin
 
-          mkdir -p $out/share/{pixmaps,applications}
-          cp rc/icons/map.png $out/share/pixmaps/com.github.cubitect.cubiomes-viewer.png
+          mkdir -p $out/share/{icons/hicolor/34x29/apps,applications}
+          cp rc/icons/map.png $out/share/icons/hicolor/34x29/apps/com.github.cubitect.cubiomes-viewer.png
           cp etc/com.github.cubitect.cubiomes-viewer.desktop $out/share/applications
         ''
     }
