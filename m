From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.efa: 3.4.0 -> 3.4.1
Date: Mon, 23 Nov 2026 17:45:47 +0000
Message-ID: <592202.patch.bcad020a5000@nixpkgs.nixlore.dev>
In-Reply-To: <592202@nixpkgs.nixlore.dev>
References: <592202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592202/commits/bcad020a5000e7c6e845887f0599916da9c04d2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/efa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/efa/default.nix b/pkgs/os-specific/linux/efa/default.nix
index ffd8ebb9c3c2..ba02ae9adfdc 100644
--- a/pkgs/os-specific/linux/efa/default.nix
+++ b/pkgs/os-specific/linux/efa/default.nix
@@ -12,7 +12,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "efa";
-  version = "3.4.0";
+  version = "3.4.1";
   name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
 
   __structuredAttrs = true;
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "amzn";
     repo = "amzn-drivers";
     tag = "${rev-prefix}${finalAttrs.version}";
-    hash = "sha256-F7ysRtUW+8xdrQDQN08/c21iF72aB1lhKAQrjYymbcQ=";
+    hash = "sha256-EtOTdGGhSgif1rzl9w4T1qxUZf3e+qtQwR9e57aZ4HY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/kernel/linux/efa";
