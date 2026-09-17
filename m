From: "Ponky" <jonathan.zimpfer+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] masterpdfeditor: 5.9.98 -> 5.9.99
Date: Thu, 17 Sep 2026 07:04:02 +0000
Message-ID: <564124.patch.20e26ef91373@nixpkgs.nixlore.dev>
In-Reply-To: <564124@nixpkgs.nixlore.dev>
References: <564124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564124/commits/20e26ef91373baee0810a8c196cd813c5ccee4e6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 47b84de55aa80348b5ab5bc1abacd00587600777)
---
 pkgs/by-name/ma/masterpdfeditor/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/masterpdfeditor/package.nix b/pkgs/by-name/ma/masterpdfeditor/package.nix
index f9df3696180b..fa926431b0e1 100644
--- a/pkgs/by-name/ma/masterpdfeditor/package.nix
+++ b/pkgs/by-name/ma/masterpdfeditor/package.nix
@@ -14,10 +14,9 @@
   nix-update,
   writeShellScript,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "masterpdfeditor";
-  version = "5.9.98";
+  version = "5.9.99";
 
   src =
     let
@@ -29,8 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
         aarch64-linux = "https://code-industry.net/public/master-pdf-editor-${finalAttrs.version}-qt5.arm64.tar.gz";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-KNAssyWLeMqtMyZQIF6Qr1K/9tioC4cD84lL9c1iMgM=";
-        aarch64-linux = "sha256-+jNXO4fbbkh9Uea0N+0fJbHRMu9zS/d7o8W4D2+7kMI=";
+        x86_64-linux = "sha256-ksVuJyuImstESVwHUmOUv6aERosg6g5bSsRvPSf5EVM=";
+        aarch64-linux = "sha256-IxWYzb1assCMBNjj5VZbfuhkzVrMpU5Oz/N+kd4CxHw=";
       };
     };
 
