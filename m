From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbtpl: 1.1.0 -> 1.2.0
Date: Wed, 05 Aug 2026 18:33:38 +0000
Message-ID: <549625.patch.8c260663b3e6@nixpkgs.nixlore.dev>
In-Reply-To: <549625@nixpkgs.nixlore.dev>
References: <549625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549625/commits/8c260663b3e6ac3064fb988d20a662f814f2afab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbtpl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/db/dbtpl/package.nix b/pkgs/by-name/db/dbtpl/package.nix
index d4fa2c6a61b7..d49c97a91a0b 100644
--- a/pkgs/by-name/db/dbtpl/package.nix
+++ b/pkgs/by-name/db/dbtpl/package.nix
@@ -10,16 +10,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "dbtpl";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "xo";
     repo = "dbtpl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r0QIgfDSt7HWnIDnJWGbwkqkXWYWGXoF5H/+zS6gEtE=";
+    hash = "sha256-mY3UyTDlofSgkOjlJTVCtJz26DVoxzOjzZ9paFBpB3M=";
   };
 
-  vendorHash = "sha256-scJRJaaccQovxhzC+/OHuPR4NRaE8+u57S1JY40bif8=";
+  vendorHash = "sha256-Gr2gNIasf5/CGqUx1ONkqICcjJvOQyC322S/lH+a0U0=";
 
   nativeBuildInputs = [
     installShellFiles
