From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: move pdsc_precomp to cross_tools output
Date: Sun, 15 Nov 2026 05:43:48 +0000
Message-ID: <588478.patch.f0ccc86618c2@nixpkgs.nixlore.dev>
In-Reply-To: <588478@nixpkgs.nixlore.dev>
References: <588478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588478/commits/f0ccc86618c2483c0facbc2d9c6716b598a0df2e
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed at build time for the imagination mesa driver
---
 pkgs/development/libraries/mesa/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 7f2311597a7e..987047074baf 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -349,6 +349,7 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput bin/panfrost_texfeatures $cross_tools
     moveToOutput bin/panfrostdump $cross_tools
     moveToOutput bin/pco_clc $cross_tools
+    moveToOutput bin/pdsc_precomp $cross_tools
     moveToOutput bin/vtn_bindgen2 $cross_tools
 
     moveToOutput "lib/lib*OpenCL*" $opencl
