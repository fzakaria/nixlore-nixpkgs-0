From: "Saleh Hassen" <14154689+salehihassen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] displaylink: 6.2.0-30 -> 6.3.0-48
Date: Sat, 26 Sep 2026 21:26:04 +0000
Message-ID: <567247.patch.4963f015b002@nixpkgs.nixlore.dev>
In-Reply-To: <567247@nixpkgs.nixlore.dev>
References: <567247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567247/commits/4963f015b0021fd12508316140e458f66c6d94c6
X-GitHub-Login: salehihassen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex CLI, GPT-6-Sol
---
 pkgs/os-specific/linux/displaylink/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/displaylink/default.nix b/pkgs/os-specific/linux/displaylink/default.nix
index 980e59b2bf57..7334330eb0db 100644
--- a/pkgs/os-specific/linux/displaylink/default.nix
+++ b/pkgs/os-specific/linux/displaylink/default.nix
@@ -28,28 +28,28 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "displaylink";
-  version = "6.2.0-30";
+  version = "6.3.0-48";
 
   src = requireFile rec {
-    name = "displaylink-620.zip";
-    hash = "sha256-JQO7eEz4pdoPkhcn9tIuy5R4KyfsCniuw6eXw/rLaYE=";
+    name = "displaylink-630.zip";
+    hash = "sha256-cmmFbHUnBgxRMhXOG1o2/vB02Oicq4m8qxPfNCrM4Jg=";
     message = ''
       In order to install the DisplayLink drivers, you must first
       comply with DisplayLink's EULA and download the binaries and
       sources from here:
 
-      https://www.synaptics.com/products/displaylink-usb-graphics-software-ubuntu-62
+      https://www.synaptics.com/products/displaylink-usb-graphics-software-ubuntu-63
 
       Once you have downloaded the file, please use the following
       commands and re-run the installation:
 
-      mv $PWD/"DisplayLink USB Graphics Software for Ubuntu6.2-EXE.zip" $PWD/${name}
+      mv $PWD/"DisplayLink USB Graphics Software for Ubuntu6.3-EXE.zip" $PWD/${name}
       nix-prefetch-url file://$PWD/${name}
 
       Alternatively, you can use the following command to download the
       file directly:
 
-      nix-prefetch-url --name ${name} https://www.synaptics.com/sites/default/files/exe_files/2025-09/DisplayLink%20USB%20Graphics%20Software%20for%20Ubuntu6.2-EXE.zip
+      nix-prefetch-url --name ${name} https://www.synaptics.com/sites/default/files/exe_files/2026-06/DisplayLink%20USB%20Graphics%20Software%20for%20Ubuntu6.3-EXE.zip
     '';
   };
 
