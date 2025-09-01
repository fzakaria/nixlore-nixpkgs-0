From: "Morgan Helton" <morgan@flox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chiaki-ng: move to finalAttrs pattern
Date: Mon, 01 Sep 2025 18:09:54 +0000
Message-ID: <439275.patch.907874192f37@nixpkgs.nixlore.dev>
In-Reply-To: <439275@nixpkgs.nixlore.dev>
References: <439275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439275/commits/907874192f37fbbc56403208a3c71210518dc460
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/chiaki-ng/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/chiaki-ng/default.nix b/pkgs/games/chiaki-ng/default.nix
index c230fe10768b..98c0fc1230e6 100644
--- a/pkgs/games/chiaki-ng/default.nix
+++ b/pkgs/games/chiaki-ng/default.nix
@@ -35,7 +35,7 @@
   xxHash,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "chiaki-ng";
   version = "1.9.8";
 
@@ -126,4 +126,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     mainProgram = "chiaki";
   };
-}
+})
