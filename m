From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl: add riscv64 support
Date: Thu, 01 Oct 2026 17:18:09 +0000
Message-ID: <569094.patch.0a897a91aa00@nixpkgs.nixlore.dev>
In-Reply-To: <569094@nixpkgs.nixlore.dev>
References: <569094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569094/commits/0a897a91aa00694f4c90857d1c95d6df9fda49e6
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index b38d56a691dd..9c10c60e512c 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -324,6 +324,7 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-linux"
       "aarch64-darwin"
       "aarch64-linux"
+      "riscv64-linux"
     ];
   };
 })
