From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] monkeys-audio: remove redundant NIX_CFLAGS_COMPILE
Date: Thu, 26 Mar 2026 08:14:18 +0000
Message-ID: <503667.patch.13235e209fc2@nixpkgs.nixlore.dev>
In-Reply-To: <503667@nixpkgs.nixlore.dev>
References: <503667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503667/commits/13235e209fc20733f7a524f2c335d90bcaa38252
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monkeys-audio/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/mo/monkeys-audio/package.nix b/pkgs/by-name/mo/monkeys-audio/package.nix
index 8eda027c4488..8637254456cc 100644
--- a/pkgs/by-name/mo/monkeys-audio/package.nix
+++ b/pkgs/by-name/mo/monkeys-audio/package.nix
@@ -15,11 +15,6 @@ stdenv.mkDerivation (finalAttrs: {
     stripRoot = false;
   };
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    # Otherwise, >> related build errors are encountered
-    "-std=c++11"
-  ];
-
   nativeBuildInputs = [
     cmake
   ];
