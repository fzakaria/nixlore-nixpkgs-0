From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/61] spacebar: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:39 +0000
Message-ID: <447364.patch.109017913fe2@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/109017913fe23f26b00257728e39ab318fd770bc
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spacebar/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/sp/spacebar/package.nix b/pkgs/by-name/sp/spacebar/package.nix
index dec0ec5dc6ac..2fcb62b97851 100644
--- a/pkgs/by-name/sp/spacebar/package.nix
+++ b/pkgs/by-name/sp/spacebar/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  apple-sdk_12,
 }:
 
 stdenv.mkDerivation rec {
@@ -16,10 +15,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-4LiG43kPZtsm7SQ/28RaGMpYsDshCaGvc1mouPG3jFM=";
   };
 
-  buildInputs = [
-    apple-sdk_12
-  ];
-
   installPhase = ''
     mkdir -p $out/bin
     mkdir -p $out/share/man/man1/
