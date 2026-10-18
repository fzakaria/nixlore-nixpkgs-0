From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river: remove wayland-scanner from buildInputs
Date: Sun, 18 Oct 2026 05:01:58 +0000
Message-ID: <575489.patch.4888a570a557@nixpkgs.nixlore.dev>
In-Reply-To: <575489@nixpkgs.nixlore.dev>
References: <575489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575489/commits/4888a570a5573cc4c9c4bf19a30fc4bf550edf53
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ri/river/package.nix b/pkgs/by-name/ri/river/package.nix
index d65fdf84735a..bc910db78e4f 100644
--- a/pkgs/by-name/ri/river/package.nix
+++ b/pkgs/by-name/ri/river/package.nix
@@ -68,7 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     udev
     wayland
     wayland-protocols
-    wayland-scanner
     wlroots_0_20
   ]
   ++ lib.optionals xwaylandSupport [
