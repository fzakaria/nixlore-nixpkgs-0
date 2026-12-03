From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/42] spatialite-tools: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:57 +0000
Message-ID: <597089.patch.e9442a9b5bfa@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/e9442a9b5bfa4584d0348ca25f082b6dff1d32ee
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spatialite-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spatialite-tools/package.nix b/pkgs/by-name/sp/spatialite-tools/package.nix
index bd1bc0bacd45..69c17dbd0e6c 100644
--- a/pkgs/by-name/sp/spatialite-tools/package.nix
+++ b/pkgs/by-name/sp/spatialite-tools/package.nix
@@ -9,7 +9,7 @@
   librttopo,
   libspatialite,
   libxml2,
-  libz,
+  zlib,
   minizip,
   proj,
   readosm,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     librttopo
     libspatialite
     libxml2
-    libz
+    zlib
     minizip
     proj
     readosm
