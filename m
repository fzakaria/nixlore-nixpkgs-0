From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayback: 0.20.1 -> 0.21.1
Date: Sun, 05 Jul 2026 12:52:18 +0000
Message-ID: <538663.patch.df914c22706f@nixpkgs.nixlore.dev>
In-Reply-To: <538663@nixpkgs.nixlore.dev>
References: <538663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538663/commits/df914c22706feea26890cce0f4d8c2d09b3db7b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayback/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wayback/package.nix b/pkgs/by-name/wa/wayback/package.nix
index 4b014a1ea329..5ed8c499f363 100644
--- a/pkgs/by-name/wa/wayback/package.nix
+++ b/pkgs/by-name/wa/wayback/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "wayback";
-  version = "0.20.1";
+  version = "0.21.1";
 
   src = fetchFromGitHub {
     owner = "wabarc";
     repo = "wayback";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GnirEgJHgZVzxkFFVDU9795kgvMTitnH+xWd7ooNf7Y=";
+    hash = "sha256-+QtO12wyWjMNbPUFaUIhozJgdYOUDclqcdRaMnMjxpI=";
   };
 
-  vendorHash = "sha256-vk9c+U8mKwT03dHV9labvCOM2Ip1vk7AeiTleEBuNP4=";
+  vendorHash = "sha256-bygzgh20xgNGWl93Mj+g+7P9Vko96HGGXObFw1tDZ5s=";
 
   doCheck = false;
 
