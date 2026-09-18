From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmplay-libvgm: 0.52.0-unstable-2026-08-24 -> 0.52.0-unstable-2026-09-08
Date: Fri, 18 Sep 2026 07:13:15 +0000
Message-ID: <564466.patch.8a7dbf33a0c4@nixpkgs.nixlore.dev>
In-Reply-To: <564466@nixpkgs.nixlore.dev>
References: <564466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564466/commits/8a7dbf33a0c426d1f1fd06e3fce9bb59a312a44d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmplay-libvgm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmplay-libvgm/package.nix b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
index 7a8f0766d287..22fb7ef80906 100644
--- a/pkgs/by-name/vg/vgmplay-libvgm/package.nix
+++ b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmplay-libvgm";
-  version = "0.52.0-unstable-2026-08-24";
+  version = "0.52.0-unstable-2026-09-08";
 
   src = fetchFromGitHub {
     owner = "ValleyBell";
     repo = "vgmplay-libvgm";
-    rev = "4208caf6b48a323db660f23f920c09dd4fff8957";
-    hash = "sha256-0imOV2Yb16V/BOM+Ajj3q8S3Lun3V7MRU1dREbEOEnY=";
+    rev = "14e1b4edf53a66ee5d9fdb0c584d6d564cd27ac4";
+    hash = "sha256-Qy4G3uCC3p/VmolTzl7b5p9HLw2QXvl51jAJMIElBXQ=";
   };
 
   # We don't want text files in bindir
