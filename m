From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] openh264: windows -> windowsPackages
Date: Wed, 17 Sep 2025 21:40:29 +0000
Message-ID: <443874.patch.c530c4826360@nixpkgs.nixlore.dev>
In-Reply-To: <443874@nixpkgs.nixlore.dev>
References: <443874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443874/commits/c530c4826360114687aa5ccb09b8ab8f7684d8df
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openh264/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openh264/package.nix b/pkgs/by-name/op/openh264/package.nix
index dd3c0893c854..30c2e51e8796 100644
--- a/pkgs/by-name/op/openh264/package.nix
+++ b/pkgs/by-name/op/openh264/package.nix
@@ -8,7 +8,7 @@
   ninja,
   pkg-config,
   stdenv,
-  windows,
+  windowsPackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtest
   ]
   ++ lib.optionals stdenv.hostPlatform.isWindows [
-    windows.pthreads
+    windowsPackages.pthreads
   ];
 
   strictDeps = true;
