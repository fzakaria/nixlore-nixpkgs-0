From: "fmbearmf" <77757734+fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nzportable: fix dependencies
Date: Tue, 23 Sep 2025 02:32:43 +0000
Message-ID: <445386.patch.d36b1912e7fb@nixpkgs.nixlore.dev>
In-Reply-To: <445386@nixpkgs.nixlore.dev>
References: <445386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445386/commits/d36b1912e7fb08dfb10dbf27bca37eda1d65e667
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds xorg.libxcb to buildInputs
---
 pkgs/by-name/nz/nzportable/fteqw.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nz/nzportable/fteqw.nix b/pkgs/by-name/nz/nzportable/fteqw.nix
index be8173db02b2..89ba5709e9d4 100644
--- a/pkgs/by-name/nz/nzportable/fteqw.nix
+++ b/pkgs/by-name/nz/nzportable/fteqw.nix
@@ -61,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libGL
+    xorg.libxcb
     xorg.libX11
     xorg.libXrandr
     xorg.libXcursor
