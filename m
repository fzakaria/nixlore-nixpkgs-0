From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chalk: 1.29.4 -> 1.34.9
Date: Fri, 19 Dec 2025 17:07:58 +0000
Message-ID: <472450.patch.622835076f25@nixpkgs.nixlore.dev>
In-Reply-To: <472450@nixpkgs.nixlore.dev>
References: <472450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472450/commits/622835076f2567b5a9936e5e160f7f7062b56803
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chalk/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ch/chalk/package.nix b/pkgs/by-name/ch/chalk/package.nix
index 06543f7c1a90..fb794b4b81e9 100644
--- a/pkgs/by-name/ch/chalk/package.nix
+++ b/pkgs/by-name/ch/chalk/package.nix
@@ -6,7 +6,7 @@
 let
   # This derivation is adapted from the
   # install script that Chalk recommends: https://api.chalk.ai/install.sh
-  chalkVersion = "1.29.4";
+  chalkVersion = "1.34.9";
   chalkPathPiecesByNixSystem = {
     "aarch64-darwin" = "Darwin/aarch64";
     "x86_64-darwin" = "Darwin/x86_64";
@@ -14,10 +14,10 @@ let
     "x86_64-linux" = "Linux/x86_64";
   };
   chalkHashByNixSystem = {
-    "aarch64-darwin" = "sha256-zHPfyeHdHfbxrUhjLJHbLkeuu7WwK4jtYX7bk5wimX0=";
-    "x86_64-darwin" = "sha256-D6lBrnBlD+OU5kQv6b6BzK+u7vB91rTtYpz8iBUeWdA=";
-    "aarch64-linux" = "sha256-XHaCLxVJbXjPILczDGWLFqP0q/nBO5O2A9lghkvM474=";
-    "x86_64-linux" = "sha256-hlNljLJm+m7l+Djni+ATKyWKSGKSDP0YN3CuJ4fXmWg=";
+    "aarch64-darwin" = "sha256-owDGsT/2tU1Y3JKWAQkYNG18dOxXIST/3bfjXJf1gXU=";
+    "x86_64-darwin" = "sha256-lCRYekUmXFW6V/zvbvWCqzxr0bbpvQwk1wgWtAYuPuQ=";
+    "aarch64-linux" = "sha256-uvhjhLbVBGB5SNFbfgtpaeLULFnEm3x8fN9ffyJzSSM=";
+    "x86_64-linux" = "sha256-lC5SwvZzYJqomRrK42roSQr4/GZScM2VdgiQ9DOSkHQ=";
   };
   chalkHash = chalkHashByNixSystem."${stdenv.system}";
   chalkPathPieces = chalkPathPiecesByNixSystem."${stdenv.system}";
