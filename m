From: "holly" <oliviafloof@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayle: 0.2.3 -> 0.3.0
Date: Mon, 18 May 2026 11:49:15 +0000
Message-ID: <521548.patch.7df0ddc300d3@nixpkgs.nixlore.dev>
In-Reply-To: <521548@nixpkgs.nixlore.dev>
References: <521548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521548/commits/7df0ddc300d3d87c59b87c26a084ce03a852f210
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7fa72c7d6ae678e6b3f980bf026f9359d9fbad57)
---
 pkgs/by-name/wa/wayle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wayle/package.nix b/pkgs/by-name/wa/wayle/package.nix
index 9af0d7a890fe..f66f3fd2939b 100644
--- a/pkgs/by-name/wa/wayle/package.nix
+++ b/pkgs/by-name/wa/wayle/package.nix
@@ -24,7 +24,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wayle";
-  version = "0.2.3";
+  version = "0.3.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -33,10 +33,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "wayle-rs";
     repo = "wayle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K4ItGV7kTZrm3uqHeN/hSZjKzkQpSn+nan3509FYUQw=";
+    hash = "sha256-4hnbv31BWu6KbdSHphHnpl80R0ByxS0RxsM5uqtNnCU=";
   };
 
-  cargoHash = "sha256-omCcKXYouS9qPdhVINJC2mAjI7uG0M9MH14BN/4Zegs=";
+  cargoHash = "sha256-sXoqNF7hzE97PkRMBnxVFNPa92CgD5gYeMd0RmzPJzY=";
 
   nativeBuildInputs = [
     copyDesktopItems
