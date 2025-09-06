From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] houdini: 20.5.684 -> 21.0.440
Date: Sat, 06 Sep 2025 07:15:05 +0000
Message-ID: <440606.patch.a3eb7add06bd@nixpkgs.nixlore.dev>
In-Reply-To: <440606@nixpkgs.nixlore.dev>
References: <440606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440606/commits/a3eb7add06bd13160e1c97dbac94625cfc958dce
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/houdini/package.nix | 3 +++
 pkgs/by-name/ho/houdini/runtime.nix | 6 +++---
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index c5ec5f4711b4..a0e7c9a723b3 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -33,6 +33,7 @@ buildFHSEnv {
       nspr
       expat
       pciutils
+      libdrm
       libxkbcommon
       libudev0-shim
       tbb
@@ -63,6 +64,8 @@ buildFHSEnv {
       libXScrnSaver
       libXrandr
       libxcb
+      libxkbfile
+      libxshmfence
       xcbutil
       xcbutilimage
       xcbutilrenderutil
diff --git a/pkgs/by-name/ho/houdini/runtime.nix b/pkgs/by-name/ho/houdini/runtime.nix
index b462ccf5bb1b..e8a161b18108 100644
--- a/pkgs/by-name/ho/houdini/runtime.nix
+++ b/pkgs/by-name/ho/houdini/runtime.nix
@@ -1,12 +1,12 @@
 { requireFile, callPackage }:
 
 callPackage ./runtime-build.nix rec {
-  version = "20.5.684";
+  version = "21.0.440";
   eulaDate = "2021-10-13";
   src = requireFile {
     name = "houdini-${version}-linux_x86_64_gcc11.2.tar.gz";
-    hash = "sha256-cyFeeKBCV1EGdgruQ71EnEJOVndn1SKSiCtD6WRc878=";
+    hash = "sha256-qHRR+RRtUgUam6FC1TWTZjg1FSakjLoMYVaiIfO+WOY=";
     url = "https://www.sidefx.com/download/daily-builds/?production=true";
   };
-  outputHash = "sha256-mAX4jSdV0/DC+48O7d1hgmKjC1leKm1QgSBMbyAxyFs=";
+  outputHash = "sha256-SSBiqNZRnxz6tnvusYRi2UASY1k3voiblDpkiu+qU0w=";
 }
