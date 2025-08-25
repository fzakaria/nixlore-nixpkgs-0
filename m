From: "SkohTV" <qlpth+github@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fractal: add missing `libwebp` runtime dependency
Date: Mon, 25 Aug 2025 01:24:17 +0000
Message-ID: <436623.patch.3f2b5120433f@nixpkgs.nixlore.dev>
In-Reply-To: <436623@nixpkgs.nixlore.dev>
References: <436623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436623/commits/3f2b5120433ff0a32c82777922ed939c99756cb5
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fractal/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/fractal/package.nix b/pkgs/by-name/fr/fractal/package.nix
index cfa580c253c1..50e7e5381180 100644
--- a/pkgs/by-name/fr/fractal/package.nix
+++ b/pkgs/by-name/fr/fractal/package.nix
@@ -26,6 +26,7 @@
   xdg-desktop-portal,
   libseccomp,
   glycin-loaders,
+  libwebp,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -87,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
     xdg-desktop-portal
     libseccomp
+    libwebp
   ]
   ++ (with gst_all_1; [
     gstreamer
