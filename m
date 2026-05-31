From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] megacmd: use fuse3
Date: Sun, 31 May 2026 19:16:50 +0000
Message-ID: <526464.patch.101e9940db91@nixpkgs.nixlore.dev>
In-Reply-To: <526464@nixpkgs.nixlore.dev>
References: <526464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526464/commits/101e9940db9101cc28554e845426e75859f77b81
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/me/megacmd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/megacmd/package.nix b/pkgs/by-name/me/megacmd/package.nix
index 0fd406c6f45a..e6fc4c56152d 100644
--- a/pkgs/by-name/me/megacmd/package.nix
+++ b/pkgs/by-name/me/megacmd/package.nix
@@ -7,7 +7,7 @@
   fetchFromGitHub,
   file,
   ffmpeg,
-  fuse,
+  fuse3,
   icu,
   libmediainfo,
   libsodium,
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     cryptopp
     curl
     ffmpeg
-    fuse
+    fuse3
     icu
     libmediainfo
     libsodium
