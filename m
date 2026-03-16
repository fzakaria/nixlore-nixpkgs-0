From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] nextpnr-xilinx: 0.8.2-unstable-2026-02-25 -> 0.8.2-unstable-2026-03-13
Date: Mon, 16 Mar 2026 21:58:07 +0000
Message-ID: <500528.patch.dfdf3e4cc028@nixpkgs.nixlore.dev>
In-Reply-To: <500528@nixpkgs.nixlore.dev>
References: <500528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500528/commits/dfdf3e4cc02860a2bbf7bc40b1bf7980447f4710
X-GitHub-Login: xesxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextpnr-xilinx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nextpnr-xilinx/package.nix b/pkgs/by-name/ne/nextpnr-xilinx/package.nix
index 09d2fc588f53..44482a1aacbe 100644
--- a/pkgs/by-name/ne/nextpnr-xilinx/package.nix
+++ b/pkgs/by-name/ne/nextpnr-xilinx/package.nix
@@ -28,13 +28,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nextpnr-xilinx";
-  version = "0.8.2-unstable-2026-02-25";
+  version = "0.8.2-unstable-2026-03-13";
 
   src = fetchFromGitHub {
     owner = "openXC7";
     repo = "nextpnr-xilinx";
-    rev = "72d8217b80cafed22cbac1253a2f23ca1ee10806";
-    hash = "sha256-YIwJfh6epUDGfWwHS0zjfcrx5A68NUY6gxyuEBb0g3A=";
+    rev = "96bb068afdb941e9292509a28b079c14c26ceca6";
+    hash = "sha256-l9V7glWRtt9NUAKV00zeacA4vyFjwhfxv3mfDEF4lgI=";
   };
 
   nativeBuildInputs = [
