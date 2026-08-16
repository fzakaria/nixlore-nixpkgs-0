From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerbil-unstable: fix version
Date: Sun, 16 Aug 2026 00:29:37 +0000
Message-ID: <553162.patch.ec699903baf1@nixpkgs.nixlore.dev>
In-Reply-To: <553162@nixpkgs.nixlore.dev>
References: <553162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553162/commits/ec699903baf15771eeb74c2ac3ab8a264054350a
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gerbil/unstable.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gerbil/unstable.nix b/pkgs/development/compilers/gerbil/unstable.nix
index 871bbcb72242..680bffc45656 100644
--- a/pkgs/development/compilers/gerbil/unstable.nix
+++ b/pkgs/development/compilers/gerbil/unstable.nix
@@ -5,7 +5,7 @@
 }:
 
 callPackage ./build.nix rec {
-  version = "unstable-2023-12-06";
+  version = "0.18.1-unstable-2023-12-06";
   git-version = "0.18.1";
   src = fetchFromGitHub {
     owner = "mighty-gerbils";
