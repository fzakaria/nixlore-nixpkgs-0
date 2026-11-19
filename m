From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-spawn: 0.3.12 -> 0.6.3
Date: Thu, 19 Nov 2026 13:59:40 +0000
Message-ID: <590472.patch.a870c0e9075e@nixpkgs.nixlore.dev>
In-Reply-To: <590472@nixpkgs.nixlore.dev>
References: <590472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590472/commits/a870c0e9075e8fef6241a4152517ffc1e452f28f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/incus-spawn/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/in/incus-spawn/package.nix b/pkgs/by-name/in/incus-spawn/package.nix
index 5e65c423942b..a4321d4bcf56 100644
--- a/pkgs/by-name/in/incus-spawn/package.nix
+++ b/pkgs/by-name/in/incus-spawn/package.nix
@@ -14,7 +14,7 @@
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
-  version = "0.3.12";
+  version = "0.6.3";
   pname = "incus-spawn";
 
   src =
@@ -66,21 +66,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://github.com/Sanne/incus-spawn/releases/download/v${finalAttrs.version}/incus-spawn-linux-amd64";
-        hash = "sha256-2gJnH6cfQzL1BVDD80yHtWBiJ5p95SjcVshbEF1mIPo=";
+        hash = "sha256-80KPwqMuvbb4FN0lz4gnYLn5W+C9KPGF4XtROQqpPFw=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://github.com/Sanne/incus-spawn/releases/download/v${finalAttrs.version}/incus-spawn-linux-aarch64";
-        hash = "sha256-Iwg71OUhJNdZc7/z1lVa87CMSKzvVisaat7W1Poxl2c=";
+        hash = "sha256-ngELWHzKRW2q0loR/Wan8FKhTdzFLpJAGmbnhhw1BaA=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://github.com/Sanne/incus-spawn/releases/download/v${finalAttrs.version}/incus-spawn-macos-aarch64";
-        hash = "sha256-sfEY1AQYJKTEFBOX91QTpQtCgCrd/++eXWLZIgtXE/s=";
+        hash = "sha256-hgH3xTShlpURkNqnQf3wmMP/R0BfiJOTRLyhvNJ7OtQ=";
       };
     };
 
     git-remote-isx = fetchurl {
       url = "https://github.com/Sanne/incus-spawn/releases/download/v${finalAttrs.version}/git-remote-isx";
-      hash = "sha256-I9zmdLzO7VcfLHdgFD2Lvwiq4fkDw885j1JWsL8c+hA=";
+      hash = "sha256-Og1xfxjG01/CcmbikeO5H3Jc3Beyctt7KZWr5Lcs9LY=";
     };
 
     tests.version = testers.testVersion {
