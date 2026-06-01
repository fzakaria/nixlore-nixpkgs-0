From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s3fs: 1.95 -> 1.97
Date: Mon, 01 Jun 2026 08:19:28 +0000
Message-ID: <526659.patch.c165a6ffc281@nixpkgs.nixlore.dev>
In-Reply-To: <526659@nixpkgs.nixlore.dev>
References: <526659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526659/commits/c165a6ffc28188381b6bb1372a0ee344a50364bf
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/s3fs-fuse/s3fs-fuse/releases/tag/v1.97
Diff: https://github.com/s3fs-fuse/s3fs-fuse/compare/v1.95...v1.97
---
 pkgs/by-name/s3/s3fs/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/s3/s3fs/package.nix b/pkgs/by-name/s3/s3fs/package.nix
index 90efb7f25982..e9b4f107c48f 100644
--- a/pkgs/by-name/s3/s3fs/package.nix
+++ b/pkgs/by-name/s3/s3fs/package.nix
@@ -7,25 +7,25 @@
   curl,
   openssl,
   libxml2,
-  fuse,
+  fuse3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s3fs-fuse";
-  version = "1.95";
+  version = "1.97";
 
   src = fetchFromGitHub {
     owner = "s3fs-fuse";
     repo = "s3fs-fuse";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-wHszw3S+fuZRwTvJy+FkxQTR2BAvr8H924Wd4/C5heE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iggSIrmxnhINdzJm60yTWkmDwUWJRNNVqwHGd2Lb7lw=";
   };
 
   buildInputs = [
     curl
     openssl
     libxml2
-    fuse
+    fuse3
   ];
   nativeBuildInputs = [
     autoreconfHook
