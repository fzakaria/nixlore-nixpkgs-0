From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumiPackages.pulumi-scala: 0.5.1 -> 0.5.2
Date: Fri, 18 Sep 2026 21:33:30 +0000
Message-ID: <564718.patch.e0860146b54d@nixpkgs.nixlore.dev>
In-Reply-To: <564718@nixpkgs.nixlore.dev>
References: <564718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564718/commits/e0860146b54df1e95a41093ce6b9cb84759c3ba6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/plugins/pulumi-scala/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-scala/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-scala/package.nix
index 2c9382d91128..1da3b3fb9621 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-scala/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-scala/package.nix
@@ -5,17 +5,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pulumi-scala";
-  version = "0.5.1";
+  version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "VirtusLab";
     repo = "besom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gy/a8xd+Ny47euxQbVxcOlgcJNSP25Cump2NJ63bkV4=";
+    hash = "sha256-5xGg+8oQBmjO6oHCsTjIlQQar/xd/n1ouzfArj2vh70=";
   };
 
   sourceRoot = "source/language-plugin/pulumi-language-scala";
-  vendorHash = "sha256-GGkHKLKtcx/uW9CvrFIFKr2sZD3Mx0RYQM3lI9HvMXY=";
+  vendorHash = "sha256-BFY77GGTW9GaNG93OSJrr3CPRe5JQhxDhqNPuv/ouuw=";
 
   postInstall = ''
     mv $out/bin/language-host $out/bin/${finalAttrs.meta.mainProgram}
