From: "Philipp Jonas" <pjjonas@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbootxyz-efi: 2.0.88 -> 3.0.3
Date: Mon, 30 Nov 2026 19:08:48 +0000
Message-ID: <595735.patch.16f40db775df@nixpkgs.nixlore.dev>
In-Reply-To: <595735@nixpkgs.nixlore.dev>
References: <595735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595735/commits/16f40db775df07b9b756f9686f36bd0a2718caf2
X-GitHub-Login: pjjonas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbootxyz-efi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netbootxyz-efi/package.nix b/pkgs/by-name/ne/netbootxyz-efi/package.nix
index 28af5219a34e..c2afb198cc23 100644
--- a/pkgs/by-name/ne/netbootxyz-efi/package.nix
+++ b/pkgs/by-name/ne/netbootxyz-efi/package.nix
@@ -4,15 +4,15 @@
   fetchurl,
 }:
 let
-  version = "2.0.88";
+  version = "3.0.3";
   platformMap = {
     aarch64-linux = {
       url = "https://github.com/netbootxyz/netboot.xyz/releases/download/${version}/netboot.xyz-arm64.efi";
-      hash = "sha256-AeW92FU65XVJKGPi+A/iz7Jvtb7wKIO3xG3Cx7v4kRg=";
+      hash = "sha256-6Oq778g8HbSa53PZ4zGM8JEYKlH7uGr/h7yHHoZ65ho=";
     };
     x86_64-linux = {
       url = "https://github.com/netbootxyz/netboot.xyz/releases/download/${version}/netboot.xyz.efi";
-      hash = "sha256-ipbZJ0mPCuwzb/TDtXXUBTuWOcSsKGAJ1GEGIgB2G7E=";
+      hash = "sha256-Vrsh6fbXnq25R+cDGgiMmvzEiqHrmbJQLRYfCxxYaoI=";
     };
   };
 in
