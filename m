From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.ena: 2.17.4 -> 2.18.0
Date: Thu, 10 Dec 2026 16:50:49 +0000
Message-ID: <600417.patch.eec5029652ab@nixpkgs.nixlore.dev>
In-Reply-To: <600417@nixpkgs.nixlore.dev>
References: <600417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600417/commits/eec5029652ab099444ebc725e6b3336b9945cd7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ena/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index 526ba5efefe7..a8e76bf734de 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -10,7 +10,7 @@ let
   rev-prefix = "ena_linux_";
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.17.4";
+  version = "2.18.0";
   pname = "ena";
   name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "amzn";
     repo = "amzn-drivers";
     rev = "${rev-prefix}${finalAttrs.version}";
-    hash = "sha256-C4nw+RhBukUuSVMpXZ1hlpwxk58KgM+kpdht+BywbZ4=";
+    hash = "sha256-nSGPO4ZKoneMgtbL9yNB6iL8ozLQSK7u8taEE97KLz8=";
   };
 
   hardeningDisable = [ "pic" ];
