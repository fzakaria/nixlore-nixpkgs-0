From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmplay-libvgm: 0.51.1-unstable-2025-12-31 -> 0.52.0-unstable-2026-01-31
Date: Thu, 05 Feb 2026 01:17:46 +0000
Message-ID: <487092.patch.c1d5f03906ac@nixpkgs.nixlore.dev>
In-Reply-To: <487092@nixpkgs.nixlore.dev>
References: <487092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487092/commits/c1d5f03906ac0d31b5b34fe61c2c1c2218d47e7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmplay-libvgm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmplay-libvgm/package.nix b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
index 56579aeb4b6f..af26a0038758 100644
--- a/pkgs/by-name/vg/vgmplay-libvgm/package.nix
+++ b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmplay-libvgm";
-  version = "0.51.1-unstable-2025-12-31";
+  version = "0.52.0-unstable-2026-01-31";
 
   src = fetchFromGitHub {
     owner = "ValleyBell";
     repo = "vgmplay-libvgm";
-    rev = "e8f07455854053cb676967112c3ddf414bb8c1ea";
-    hash = "sha256-YNaswHUFcTXncj+TKXQq5AhCLrM0SZ/EaO7hXb0OQLM=";
+    rev = "2a8f3909bcfca4c595ca71c0f762ff495a29e130";
+    hash = "sha256-TJUhE4te/nZOsckgMksWcqawsWR8r3OInJoVrv+NVAQ=";
   };
 
   nativeBuildInputs = [
