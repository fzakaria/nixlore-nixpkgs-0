From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.aws-neuronx: 2.31.7.0 -> 2.31.8.0
Date: Mon, 30 Nov 2026 08:02:51 +0000
Message-ID: <595454.patch.3dcf66ca77d5@nixpkgs.nixlore.dev>
In-Reply-To: <595454@nixpkgs.nixlore.dev>
References: <595454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595454/commits/3dcf66ca77d5f0b67d419d136ee8ec6d3800934d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/aws-neuronx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/aws-neuronx/default.nix b/pkgs/os-specific/linux/aws-neuronx/default.nix
index 6c6ecb59b18d..70035414df15 100644
--- a/pkgs/os-specific/linux/aws-neuronx/default.nix
+++ b/pkgs/os-specific/linux/aws-neuronx/default.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-neuronx";
-  version = "2.31.7.0";
+  version = "2.31.8.0";
   name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
 
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "aws-neuron";
     repo = "aws-neuron-driver";
     tag = finalAttrs.version;
-    hash = "sha256-FkGAyDjHit7aYajMaJoF4tVDHbfb+8OlCze+ZMIr8kA=";
+    hash = "sha256-GZzaL4jma/UwDbMmx+3yEMpRivXcXvZiAT+PI9DxovM=";
   };
 
   hardeningDisable = [ "pic" ];
