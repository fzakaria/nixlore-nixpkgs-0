From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] julia: add __structuredAttrs = true;
Date: Thu, 10 Sep 2026 09:31:26 +0000
Message-ID: <561865.patch.104561095ccf@nixpkgs.nixlore.dev>
In-Reply-To: <561865@nixpkgs.nixlore.dev>
References: <561865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561865/commits/104561095ccf694d10725301fcfbb0bbdd1cac07
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

required for adding new package julia_113
---
 pkgs/development/compilers/julia/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 85b22313cc24..af09a91b3210 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -68,6 +68,7 @@ stdenv.mkDerivation rec {
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     which
