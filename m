From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vgmplay-libvgm: 0.51.1-unstable-2025-04-05 -> 0.51.1-unstable-2025-11-15
Date: Sat, 15 Nov 2025 17:18:13 +0000
Message-ID: <461981.patch.9a75336ac318@nixpkgs.nixlore.dev>
In-Reply-To: <461981@nixpkgs.nixlore.dev>
References: <461981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461981/commits/9a75336ac3181e4311e9c7cf8dc6e7c020273596
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmplay-libvgm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmplay-libvgm/package.nix b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
index 9e46d9ebe389..76ffc613df76 100644
--- a/pkgs/by-name/vg/vgmplay-libvgm/package.nix
+++ b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmplay-libvgm";
-  version = "0.51.1-unstable-2025-04-05";
+  version = "0.51.1-unstable-2025-11-15";
 
   src = fetchFromGitHub {
     owner = "ValleyBell";
     repo = "vgmplay-libvgm";
-    rev = "7aa3f749468e15ea6dcb94edce51315c19ee448e";
-    hash = "sha256-g+nG+OdZjeHaLADQts0PcKbs3dXoBvL9qLgds+ozyRw=";
+    rev = "5b2e6b7d978d2de060b4840929e64c5bb239bfe2";
+    hash = "sha256-wgi1PofdPG5JU4cYrTw7mIJKT8gxy6PTKBbiTd7wlpQ=";
   };
 
   nativeBuildInputs = [
