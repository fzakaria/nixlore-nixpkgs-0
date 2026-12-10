From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.aws-neuronx: 2.31.8.0 -> 2.32.6.0
Date: Thu, 10 Dec 2026 08:37:55 +0000
Message-ID: <600235.patch.c74a50628dec@nixpkgs.nixlore.dev>
In-Reply-To: <600235@nixpkgs.nixlore.dev>
References: <600235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600235/commits/c74a50628dec8a62e8b1565db0aa6b6a86365561
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/aws-neuronx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/aws-neuronx/default.nix b/pkgs/os-specific/linux/aws-neuronx/default.nix
index 50627d1fb11e..78e7cdb4c698 100644
--- a/pkgs/os-specific/linux/aws-neuronx/default.nix
+++ b/pkgs/os-specific/linux/aws-neuronx/default.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-neuronx";
-  version = "2.31.8.0";
+  version = "2.32.6.0";
   name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
 
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "aws-neuron";
     repo = "aws-neuron-driver";
     tag = finalAttrs.version;
-    hash = "sha256-GZzaL4jma/UwDbMmx+3yEMpRivXcXvZiAT+PI9DxovM=";
+    hash = "sha256-HbmO5aTCGkNRyWU1aG2u167pjBrc9ADstjTVLaKYtvM=";
   };
 
   hardeningDisable = [ "pic" ];
