From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiro-cli-unwrapped: 3.5.0 -> 3.8.0
Date: Tue, 01 Dec 2026 12:32:23 +0000
Message-ID: <596089.patch.3d0827e3d1eb@nixpkgs.nixlore.dev>
In-Reply-To: <596089@nixpkgs.nixlore.dev>
References: <596089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596089/commits/3d0827e3d1eb71f032d12bb539e77cd1f18d7466
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiro-cli-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix b/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
index 7a5c43e2bfb9..33aa8d5e9fa4 100644
--- a/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
+++ b/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
@@ -14,7 +14,7 @@
 # That is handled by the kiro-cli package, which wraps this one in an FHS env.
 stdenv.mkDerivation (finalAttrs: {
   pname = "kiro-cli-unwrapped";
-  version = "3.5.0";
+  version = "3.8.0";
 
   __structuredAttrs = true;
 
@@ -23,17 +23,17 @@ stdenv.mkDerivation (finalAttrs: {
       # Since 3.0, macOS ships as a single universal tarball.
       darwin = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-universal-darwin.tar.gz";
-        hash = "sha256-byb1H+iy8m2wWORa0tT4vOd6SRZ7J9otzmcClSo2MNs=";
+        hash = "sha256-9ga7uQuezIcp+ZFLvIXhd9bv5Hj4CYxQMSUnVcOy64c=";
       };
     in
     {
       x86_64-linux = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-x86_64-linux.tar.gz";
-        hash = "sha256-mPAWt0azQtgzeg6TfKvsw4EDfi6SDqD/quZJ5R71nU4=";
+        hash = "sha256-zCnTD+syfAW4f5Kr3HE5YSWTbpegDDb3NOJiUqOlF4w=";
       };
       aarch64-linux = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-aarch64-linux.tar.gz";
-        hash = "sha256-NERP7gMpRANygsdi30/2kppR6CfdctQCy3qK++yzPn8=";
+        hash = "sha256-VQ98FViiwHdG530ql5Q0Qxw+Y88SQOae/WoiJRUDMBs=";
       };
       aarch64-darwin = darwin;
     }
