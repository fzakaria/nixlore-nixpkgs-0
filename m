From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3-volume: 3.9.0 -> 4.0.0
Date: Thu, 19 Feb 2026 21:23:43 +0000
Message-ID: <492251.patch.cda116480259@nixpkgs.nixlore.dev>
In-Reply-To: <492251@nixpkgs.nixlore.dev>
References: <492251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492251/commits/cda1164802595d56686d7383dfec318e712d0f59
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hastinbe/i3-volume/compare/v3.9.0...v4.0.0
Signed-off-by: Dan Xin <davinci42.cn@gmail.com>
---
 pkgs/by-name/i3/i3-volume/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/i3/i3-volume/package.nix b/pkgs/by-name/i3/i3-volume/package.nix
index 281a1d505f4e..5c5f832c558a 100644
--- a/pkgs/by-name/i3/i3-volume/package.nix
+++ b/pkgs/by-name/i3/i3-volume/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "i3-volume";
-  version = "3.9.0";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "hastinbe";
     repo = "i3-volume";
     rev = "v${version}";
-    hash = "sha256-vmyfEXJ/5TRWIJQCblYcy8owI03F+ARNAEd0ni5ublM=";
+    hash = "sha256-IuJK03qW/WIK1K2gWJu3V1mVJM1wJx4IAcNKUBxtXf0=";
   };
 
   buildInputs = [
@@ -35,8 +35,7 @@ stdenv.mkDerivation rec {
 
     install -Dm755 volume $out/bin/i3-volume
     mkdir -p $out/share/doc/i3-volume/
-    cp -a i3volume-alsa.conf $out/share/doc/i3-volume/i3volume-alsa.conf
-    cp -a i3volume-pulseaudio.conf $out/share/doc/i3-volume/i3volume-pulseaudio.conf
+    cp -a example.conf $out/share/doc/i3-volume/example.conf
 
     runHook postInstall
   '';
