From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.virtualjaguar: 3.12.0 -> 3.13.1
Date: Fri, 20 Nov 2026 16:27:03 +0000
Message-ID: <590903.patch.1e223dce5799@nixpkgs.nixlore.dev>
In-Reply-To: <590903@nixpkgs.nixlore.dev>
References: <590903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590903/commits/1e223dce5799351826f53fd988cbc29912e17720
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix b/pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix
index 537af3b3cc3b..b4b0953f9bdb 100644
--- a/pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore (finalAttrs: {
   core = "virtualjaguar";
-  version = "3.12.0";
+  version = "3.13.1";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "virtualjaguar-libretro";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UaRk6BxjtMEoygyor1SwzCAhtMSz3GullKvvSqGztJw=";
+    hash = "sha256-dF+uUy32ycieE+scQXfCMNzLqhW1Sad+4myR031J+rY=";
   };
 
   postPatch = ''
