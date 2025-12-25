From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: update bazel_7 fetchAttrs hash
Date: Thu, 25 Dec 2025 04:56:35 +0000
Message-ID: <474010.patch.65b29811ae48@nixpkgs.nixlore.dev>
In-Reply-To: <474010@nixpkgs.nixlore.dev>
References: <474010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474010/commits/65b29811ae489b7a57c880ebc9d296111ea3ad50
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bant/package.nix          | 4 ++--
 pkgs/by-name/en/envoy/package.nix         | 4 ++--
 pkgs/by-name/fc/fcitx5-mozc/package.nix   | 2 +-
 pkgs/by-name/mo/mozc/package.nix          | 2 +-
 pkgs/by-name/pr/protoc-gen-js/package.nix | 2 +-
 pkgs/by-name/ve/verible/package.nix       | 4 ++--
 6 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ba/bant/package.nix b/pkgs/by-name/ba/bant/package.nix
index de0d6b53e2b7..6d8720c5c5d6 100644
--- a/pkgs/by-name/ba/bant/package.nix
+++ b/pkgs/by-name/ba/bant/package.nix
@@ -44,8 +44,8 @@ buildBazelPackage rec {
   fetchAttrs = {
     hash =
       {
-        aarch64-linux = "sha256-aGfFbeosrWhNqiHV9ng59DeMZSGjaylPRfolxatauJE";
-        x86_64-linux = "sha256-nbHHkgN4O8bWZzrpQUMZbm4+iRffqdfu7C1kkLJ3GDQ=";
+        aarch64-linux = "sha256-IVih5EJAFPkuWxAvkZs+leLj/YehQyvvkbyBV81kvDA=";
+        x86_64-linux = "sha256-zSS5jCvTMXVhBkj9hlvpSP4bCmnZl3SqD68mlseNYIs=";
       }
       .${system} or (throw "No hash for system: ${system}");
   };
diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
index 9611303664ab..d265e45b5e57 100644
--- a/pkgs/by-name/en/envoy/package.nix
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -49,8 +49,8 @@ let
       depsHash
     else
       {
-        x86_64-linux = "sha256-cUpCkmJmFyd2mTImMKt5Cgi+A4bAWAXLYjJjMnV6haQ=";
-        aarch64-linux = "sha256-f1FbdFDunlF7uhCpkb5AqmKN5uimuKnFYBzXjIcRabk=";
+        x86_64-linux = "sha256-LsmR4sVrEv5C7rjBq5NeTtmD1kTB0O1OfTybGbvYXbs=";
+        aarch64-linux = "sha256-B/yzlmlj+8D9pPeETqgRL8mERoFilvbxqOhI7BK1Vwc=";
       }
       .${stdenv.system} or (throw "unsupported system ${stdenv.system}");
 
diff --git a/pkgs/by-name/fc/fcitx5-mozc/package.nix b/pkgs/by-name/fc/fcitx5-mozc/package.nix
index 66ddd8aae2cc..34d3dc40f5f4 100644
--- a/pkgs/by-name/fc/fcitx5-mozc/package.nix
+++ b/pkgs/by-name/fc/fcitx5-mozc/package.nix
@@ -69,7 +69,7 @@ buildBazelPackage {
       rm -rv "$bazelOut"/external/host_platform
     '';
 
-    hash = "sha256-nFPGhZWvzzBOSeIa35XQbK6dHgJJSYum/5X8eAA0uCY=";
+    hash = "sha256-2aanv2VIanN+y9XaKLUYjyhLZLNNUGqpQqnv7/n7CKU=";
   };
 
   preConfigure = ''
diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
index b0eb6f71c01c..9438019545e2 100644
--- a/pkgs/by-name/mo/mozc/package.nix
+++ b/pkgs/by-name/mo/mozc/package.nix
@@ -46,7 +46,7 @@ buildBazelPackage rec {
   bazel = bazel_7;
 
   fetchAttrs = {
-    hash = "sha256-c+v2vWvTmwJ7MFh3VJlUh+iSINjsX66W9K0UBX5K/1s=";
+    hash = "sha256-hKVBuLBTOE7lROqNGFPVjAftJ05+AH/F+jGBpzuOOtk=";
 
     preInstall = ''
       # Remove zip code data. It will be replaced with jp-zip-codes from nixpkgs
diff --git a/pkgs/by-name/pr/protoc-gen-js/package.nix b/pkgs/by-name/pr/protoc-gen-js/package.nix
index d2cf00a12afd..f69c58444705 100644
--- a/pkgs/by-name/pr/protoc-gen-js/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-js/package.nix
@@ -36,7 +36,7 @@ buildBazelPackage rec {
       rm -rv "$bazelOut/external/host_platform"
     '';
 
-    hash = "sha256-CekpXINZSr6Hysa4qrVkdchBla9pgBwRtqBiuUGPNq0=";
+    hash = "sha256-co9LxgFm96wrTvW2RuBYmpHJRKmx4/JEOPMo1XovBak=";
   };
 
   buildAttrs.installPhase = ''
diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
index ae5a1c37bec8..60ec42fcd874 100644
--- a/pkgs/by-name/ve/verible/package.nix
+++ b/pkgs/by-name/ve/verible/package.nix
@@ -51,8 +51,8 @@ buildBazelPackage rec {
   fetchAttrs = {
     hash =
       {
-        aarch64-linux = "sha256-SUURIZF3mlFRFKpxdHrgYAbJQ4rkkzCeqcC/1vxmreo=";
-        x86_64-linux = "sha256-p7h2L1aLzmMeWWxXC//Qau8/F4HbnUFY6aV8u7zfjRk=";
+        aarch64-linux = "sha256-SUURIZF3mlFRFKpxdHrgYAbJQ4rkkzCeqcC/2vxmreo=";
+        x86_64-linux = "sha256-WrsyslfEmkURclcpBd0+2UCwFbReuZI492zh4JH979Q=";
         aarch64-darwin = "sha256-Zn22un/KaHdTEA/ucaentR7t/krmnZQk3A+jfbPVYnA=";
       }
       .${system} or (throw "No hash for system: ${system}");
