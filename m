From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnuradio: use lndir instead of xorg.lndir
Date: Mon, 12 Jan 2026 11:23:33 +0000
Message-ID: <479311.patch.7dc2d2b587e0@nixpkgs.nixlore.dev>
In-Reply-To: <479311@nixpkgs.nixlore.dev>
References: <479311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479311/commits/7dc2d2b587e06d19290a0f0cac35374dac443256
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/wrapper.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
index b226ce3d68d6..4f171832f99c 100644
--- a/pkgs/applications/radio/gnuradio/wrapper.nix
+++ b/pkgs/applications/radio/gnuradio/wrapper.nix
@@ -9,7 +9,7 @@
   # For the wrapper
   makeWrapper,
   # For lndir
-  xorg,
+  lndir,
   # To define a the gnuradio.pkgs scope
   newScope,
   # For Emulating wrapGAppsHook3
@@ -222,7 +222,7 @@ let
           ;
         nativeBuildInputs = [
           makeWrapper
-          xorg.lndir
+          lndir
         ];
         buildCommand = ''
           mkdir $out
