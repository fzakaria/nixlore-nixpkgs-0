From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rivet: 4.1.0 -> 4.1.1
Date: Mon, 25 Aug 2025 13:15:24 +0000
Message-ID: <436773.patch.297951060951@nixpkgs.nixlore.dev>
In-Reply-To: <436773@nixpkgs.nixlore.dev>
References: <436773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436773/commits/29795106095172e212a3c9afe3daac7965bd4f42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rivet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/rivet/package.nix b/pkgs/by-name/ri/rivet/package.nix
index 6d7ad79dfdba..8cd54f03583d 100644
--- a/pkgs/by-name/ri/rivet/package.nix
+++ b/pkgs/by-name/ri/rivet/package.nix
@@ -21,11 +21,11 @@
 
 stdenv.mkDerivation rec {
   pname = "rivet";
-  version = "4.1.0";
+  version = "4.1.1";
 
   src = fetchurl {
     url = "https://www.hepforge.org/archive/rivet/Rivet-${version}.tar.bz2";
-    hash = "sha256-ZUijUaROWkMD+yJ351IWkKnYQZXfltkscHuBbztAyEM=";
+    hash = "sha256-vR1RM1XD9y8PiKly853Z8RRM6uLLRyVC5dMGD+q08cw=";
   };
 
   latex = texliveBasic.withPackages (
