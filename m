From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comigo: 1.3.4 -> 1.3.7
Date: Wed, 09 Sep 2026 01:01:12 +0000
Message-ID: <561471.patch.3f68d4b9c008@nixpkgs.nixlore.dev>
In-Reply-To: <561471@nixpkgs.nixlore.dev>
References: <561471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561471/commits/3f68d4b9c00891d7ac423a9ea986ed40bac09e0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comigo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/comigo/package.nix b/pkgs/by-name/co/comigo/package.nix
index bc5b3aa7ce50..3d66d163b5ba 100644
--- a/pkgs/by-name/co/comigo/package.nix
+++ b/pkgs/by-name/co/comigo/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "comigo";
-  version = "1.3.4";
+  version = "1.3.7";
 
   src = fetchFromGitHub {
     owner = "yumenaka";
     repo = "comigo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TaEbIKjK0ctT4DX0HYaXRakWYs2++j56OQF4fXaC+u0=";
+    hash = "sha256-7KaZTUrLRMbnLYsKHVMuU5V1XTzckpoMd90/wpkYqsc=";
   };
 
-  vendorHash = "sha256-kJ0GTLFG9YF34jKFKjlgvevWxQO6aTNJGl+a/dfTtJ8=";
+  vendorHash = "sha256-C7O0GmNSW9MGLiqXh7wwp1sq0hgzfpyPaAWnsymbq6g=";
 
   subPackages = [ "." ];
 
