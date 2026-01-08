From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmplay-libvgm: 0.51.1-unstable-2025-12-29 -> 0.51.1-unstable-2025-12-31
Date: Thu, 08 Jan 2026 21:32:15 +0000
Message-ID: <478207.patch.fb89d41c7751@nixpkgs.nixlore.dev>
In-Reply-To: <478207@nixpkgs.nixlore.dev>
References: <478207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478207/commits/fb89d41c7751865fc03a807a172c2eda25dce3ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmplay-libvgm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmplay-libvgm/package.nix b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
index 0acc311418e5..56579aeb4b6f 100644
--- a/pkgs/by-name/vg/vgmplay-libvgm/package.nix
+++ b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmplay-libvgm";
-  version = "0.51.1-unstable-2025-12-29";
+  version = "0.51.1-unstable-2025-12-31";
 
   src = fetchFromGitHub {
     owner = "ValleyBell";
     repo = "vgmplay-libvgm";
-    rev = "41877bac91d98be221b7a4c5c9d42f0869e25389";
-    hash = "sha256-5NdzeYrXgwI4avymtrZgE4qfEm+mpSa4ektY3bPj6sM=";
+    rev = "e8f07455854053cb676967112c3ddf414bb8c1ea";
+    hash = "sha256-YNaswHUFcTXncj+TKXQq5AhCLrM0SZ/EaO7hXb0OQLM=";
   };
 
   nativeBuildInputs = [
