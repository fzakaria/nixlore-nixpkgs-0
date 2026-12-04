From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/42] goverlay: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:26 +0000
Message-ID: <597288.patch.2e70cf9a8db8@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/2e70cf9a8db8146447f4344296979a840aa9dec3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit deb75c683c6d734d69d59c13557f727fac87d52b)
---
 pkgs/by-name/go/goverlay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goverlay/package.nix b/pkgs/by-name/go/goverlay/package.nix
index f46c2eaa9260..c45cc5d7fe6e 100644
--- a/pkgs/by-name/go/goverlay/package.nix
+++ b/pkgs/by-name/go/goverlay/package.nix
@@ -14,7 +14,7 @@
   lib,
   libnotify,
   libx11,
-  libz,
+  zlib,
   mangohud,
   nix-update-script,
   p7zip,
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
     patchelf $out/libexec/pascube --set-rpath ${
       lib.makeLibraryPath [
         libx11
-        libz
+        zlib
         SDL2
       ]
     }
