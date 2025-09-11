From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] amazon-ec2-utils: replace `util-linux` with `util-linuxMinimal`
Date: Thu, 11 Sep 2025 06:12:43 +0000
Message-ID: <441974.patch.6f08f88e9077@nixpkgs.nixlore.dev>
In-Reply-To: <441974@nixpkgs.nixlore.dev>
References: <441974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441974/commits/6f08f88e907785ba13f6b47280018fb63a1e049d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-ec2-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ec2-utils/package.nix b/pkgs/by-name/am/amazon-ec2-utils/package.nix
index d293d3a0d775..13f3f94962e6 100644
--- a/pkgs/by-name/am/amazon-ec2-utils/package.nix
+++ b/pkgs/by-name/am/amazon-ec2-utils/package.nix
@@ -13,7 +13,7 @@
   python3,
   stdenv,
   udevCheckHook,
-  util-linux,
+  util-linuxMinimal,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeBinPath [
           coreutils
           curl
-          util-linux
+          util-linuxMinimal
         ]
       }
 
