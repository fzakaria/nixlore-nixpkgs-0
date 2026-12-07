From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumiPackages.pulumi-java: 1.40.4 -> 1.40.5
Date: Mon, 07 Dec 2026 06:45:15 +0000
Message-ID: <598632.patch.23f1a0bc5b04@nixpkgs.nixlore.dev>
In-Reply-To: <598632@nixpkgs.nixlore.dev>
References: <598632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598632/commits/23f1a0bc5b04e10e74cc105e74e079a1d1ae413e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
index c2a2cfd8416b..d7b8d0a31e6d 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pulumi-java";
-  version = "1.40.4";
+  version = "1.40.5";
 
   src = fetchFromGitHub {
     owner = "pulumi";
     repo = "pulumi-java";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PJVfLBGa77xKMqGDs5ZeLQdooPbA7eFowfAW2xkfax8=";
+    hash = "sha256-gUSPQDSRz2XRAUu/q8ynez2ir9bQvBeArtLwH2EtYPg=";
     fetchSubmodules = true;
   };
 
