From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmplay-libvgm: 0.52.0-unstable-2026-06-07 -> 0.52.0-unstable-2026-08-24
Date: Mon, 07 Sep 2026 22:27:17 +0000
Message-ID: <561062.patch.abf76008d4e6@nixpkgs.nixlore.dev>
In-Reply-To: <561062@nixpkgs.nixlore.dev>
References: <561062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561062/commits/abf76008d4e6b9f9f03320655f73a8570ad45fb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmplay-libvgm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmplay-libvgm/package.nix b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
index 9401b106c985..7a8f0766d287 100644
--- a/pkgs/by-name/vg/vgmplay-libvgm/package.nix
+++ b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmplay-libvgm";
-  version = "0.52.0-unstable-2026-06-07";
+  version = "0.52.0-unstable-2026-08-24";
 
   src = fetchFromGitHub {
     owner = "ValleyBell";
     repo = "vgmplay-libvgm";
-    rev = "01f8136fd5602a0041504d8e2ea15d46fc71b4ba";
-    hash = "sha256-1fQgRgJC8wxON3ir8ru5wxVkcIIjMSMftYksHbRxln8=";
+    rev = "4208caf6b48a323db660f23f920c09dd4fff8957";
+    hash = "sha256-0imOV2Yb16V/BOM+Ajj3q8S3Lun3V7MRU1dREbEOEnY=";
   };
 
   # We don't want text files in bindir
