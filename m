From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ariang-native: 1.3.14 -> 1.3.15
Date: Mon, 12 Oct 2026 17:26:16 +0000
Message-ID: <573287.patch.4c416a4e6cfa@nixpkgs.nixlore.dev>
In-Reply-To: <573287@nixpkgs.nixlore.dev>
References: <573287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573287/commits/4c416a4e6cfa6954c98eda81387646831b73defd
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mayswind/AriaNg-Native/compare/1.3.14...1.3.15
---
 pkgs/by-name/ar/ariang-native/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/ariang-native/package.nix b/pkgs/by-name/ar/ariang-native/package.nix
index e7adececbf9a..a9d3a1461382 100644
--- a/pkgs/by-name/ar/ariang-native/package.nix
+++ b/pkgs/by-name/ar/ariang-native/package.nix
@@ -2,17 +2,17 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  nix-update-script,
   copyDesktopItems,
   icoutils,
   makeWrapper,
   makeDesktopItem,
   electron,
+  nix-update-script,
 }:
 
 buildNpmPackage (finalAttrs: {
   pname = "ariang-native";
-  version = "1.3.14";
+  version = "1.3.15";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -20,12 +20,12 @@ buildNpmPackage (finalAttrs: {
     owner = "mayswind";
     repo = "AriaNg-Native";
     tag = finalAttrs.version;
-    hash = "sha256-ByQPAZVQEqqjD7th0wq06NdOsAR7YchWpV3LHu4QzTk=";
+    hash = "sha256-A+kBgsEQffiJ6bUQZePx3YRTu+WFs14gFDQixpqABXE=";
   };
 
   dontNpmBuild = true;
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-mTu/QcsPq7YoUSuKtS34P+y38oIoB3zyuDL9ELQDoBQ=";
+  npmDepsHash = "sha256-gzyBs0XZ6Dhv2lhO8nx8maQ/W9R0s8XMzk+ptW/rYCE=";
   npmFlags = [ "--ignore-scripts" ];
 
   nativeBuildInputs = [
