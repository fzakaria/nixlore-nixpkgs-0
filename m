From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediamtx: 1.21.1 -> 1.22.1
Date: Wed, 18 Nov 2026 15:19:42 +0000
Message-ID: <589956.patch.4c5362bb0091@nixpkgs.nixlore.dev>
In-Reply-To: <589956@nixpkgs.nixlore.dev>
References: <589956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589956/commits/4c5362bb00913a2e4faf323d55d9c409be29f5b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediamtx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mediamtx/package.nix b/pkgs/by-name/me/mediamtx/package.nix
index d38f47506e5c..06963cfe7ce8 100644
--- a/pkgs/by-name/me/mediamtx/package.nix
+++ b/pkgs/by-name/me/mediamtx/package.nix
@@ -17,16 +17,16 @@ in
 buildGoModule (finalAttrs: {
   pname = "mediamtx";
   # check for hls.js version updates in internal/servers/hls/hlsjsdownloader/VERSION
-  version = "1.21.1";
+  version = "1.22.1";
 
   src = fetchFromGitHub {
     owner = "bluenviron";
     repo = "mediamtx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uunpfHEiBpcmzxAeV4GZnIy5sz06dye8glH8DK8DCic=";
+    hash = "sha256-0icmMg6DZWuSYh5ABRs4es+wvLfb05xi9UzKg8czbMI=";
   };
 
-  vendorHash = "sha256-Y07FF3VLPTn1ORI/9XTsm5nVVzRea6L6gjaHUP6GvFI=";
+  vendorHash = "sha256-93yUwLCzTZGDdFTNKAKT9azkigQq1hHKiuGxf6RyEEE=";
 
   postPatch = ''
     cp ${hlsJs} internal/servers/hls/hls.min.js
