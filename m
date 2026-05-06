From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yeswiki: set license
Date: Wed, 06 May 2026 09:10:51 +0000
Message-ID: <517231.patch.4a09e0766b83@nixpkgs.nixlore.dev>
In-Reply-To: <517231@nixpkgs.nixlore.dev>
References: <517231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517231/commits/4a09e0766b83efe24faf2c75032265b8c88acaeb
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: $src/LICENSE
---
 pkgs/by-name/ye/yeswiki/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ye/yeswiki/package.nix b/pkgs/by-name/ye/yeswiki/package.nix
index 6dd92d78f53f..1794e7f2a6e8 100644
--- a/pkgs/by-name/ye/yeswiki/package.nix
+++ b/pkgs/by-name/ye/yeswiki/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   fetchurl,
   unzip,
@@ -25,4 +26,8 @@ stdenv.mkDerivation {
     cp -R . $out/
     runHook postInstall
   '';
+
+  meta = {
+    license = lib.licenses.agpl3Only;
+  };
 }
