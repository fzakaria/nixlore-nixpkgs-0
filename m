From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] simpledbus: update fmt
Date: Sun, 21 Sep 2025 09:36:49 +0000
Message-ID: <444918.patch.827d69e8c9e4@nixpkgs.nixlore.dev>
In-Reply-To: <444918@nixpkgs.nixlore.dev>
References: <444918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444918/commits/827d69e8c9e4278e3d310c182562645e46f55f65
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simpledbus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simpledbus/package.nix b/pkgs/by-name/si/simpledbus/package.nix
index 60cba79849be..6ea42afeacab 100644
--- a/pkgs/by-name/si/simpledbus/package.nix
+++ b/pkgs/by-name/si/simpledbus/package.nix
@@ -4,7 +4,7 @@
   cmake,
   pkg-config,
   dbus,
-  fmt_9,
+  fmt,
   lib,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/simpledbus";
 
-  cmakeFlags = [ "-DLIBFMT_LOCAL_PATH=${fmt_9.src}" ];
+  cmakeFlags = [ "-DLIBFMT_LOCAL_PATH=${fmt.src}" ];
 
   nativeBuildInputs = [
     cmake
