From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2025-07-04 -> 1.21.1-unstable-2025-07-16
Date: Wed, 16 Jul 2025 15:26:24 +0000
Message-ID: <425817.patch.0d9513a1f13a@nixpkgs.nixlore.dev>
In-Reply-To: <425817@nixpkgs.nixlore.dev>
References: <425817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425817/commits/0d9513a1f13a860bd4d8f8ed0702d64eaafe22cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index ff77ddfe246e..9f120adbb122 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -48,7 +48,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2025-07-04";
+  version = "1.21.1-unstable-2025-07-16";
 
   nativeBuildInputs = [
     mtools
@@ -65,8 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "c21443f0b9a4dee56ab0f47b096540d6443cda9f";
-    hash = "sha256-rCMTtzNZM3KElNYwnpQOINU4CsMhIgla8JQT5Fgx2tQ=";
+    rev = "8a8904aaddcc9497b2c3d110785b52e4d1dca336";
+    hash = "sha256-q8KD4g2Sx+gnGHWi4Wpf2uJ/6YtUyqiRUXhOWLrGnxI=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
