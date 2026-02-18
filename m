From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/44] i3blocks: modernize derivation
Date: Wed, 18 Feb 2026 16:33:11 +0000
Message-ID: <491803.patch.703715839051@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/703715839051c2607a9569acd0445eecb0b9e8e8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3blocks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/i3/i3blocks/package.nix b/pkgs/by-name/i3/i3blocks/package.nix
index a9ecb366e11a..e8201faf6bac 100644
--- a/pkgs/by-name/i3/i3blocks/package.nix
+++ b/pkgs/by-name/i3/i3blocks/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
     owner = "vivien";
     repo = "i3blocks";
     rev = "3417602a2d8322bc866861297f535e1ef80b8cb0";
-    sha256 = "0v8mwnm8qzpv6xnqvrk43s4b9iyld4naqzbaxk4ldq1qkhai0wsv";
+    hash = "sha256-W3MQFZw44EbJ7Gp9rCxp1Me0iB5k5o1tN/t+jKrlFW0=";
   };
 
   patches = [
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
     (fetchpatch {
       # https://github.com/vivien/i3blocks/pull/405
       url = "https://github.com/edef1c/i3blocks/commit/d57b32f9a364aeaf36869efdd54240433c737e57.patch";
-      sha256 = "102xb0ax0hmg82dz2gzfag470dkckzf2yizai0izacvrz0d3ngj1";
+      hash = "sha256-QT47Gvh5M/UjiOpHL9yfbDZwyFPuP/GbQK9C0BVYXYA=";
     })
   ];
 
