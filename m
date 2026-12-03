From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/42] goverlay: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:37 +0000
Message-ID: <597089.patch.deb75c683c6d@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/deb75c683c6d734d69d59c13557f727fac87d52b
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goverlay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goverlay/package.nix b/pkgs/by-name/go/goverlay/package.nix
index cb71db6abdf6..4a166d7c2547 100644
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
