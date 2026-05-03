From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm: unpin nodejs
Date: Sun, 03 May 2026 22:49:32 +0000
Message-ID: <516267.patch.0124424bcf88@nixpkgs.nixlore.dev>
In-Reply-To: <516267@nixpkgs.nixlore.dev>
References: <516267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516267/commits/0124424bcf8808e1a5196c6bd2ad73a02764f83c
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 158dd1e16563..fadfd279cdc7 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -2,7 +2,7 @@
   pkgs,
   lib,
   makeWrapper,
-  nodejs ? pkgs.nodejs_20,
+  nodejs,
   config,
 }:
 
