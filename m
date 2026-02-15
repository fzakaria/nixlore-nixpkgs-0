From: "BoneWalk3r" <thecrimsonknight1230@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wivrn: 26.2.2 -> 26.2.3
Date: Sun, 15 Feb 2026 00:40:34 +0000
Message-ID: <490543.patch.cacc332e674e@nixpkgs.nixlore.dev>
In-Reply-To: <490543@nixpkgs.nixlore.dev>
References: <490543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490543/commits/cacc332e674e203bd250c3c0a98f98e5532b7ab6
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 30edf65aa3401273fed21ee0dd43f4cf0dd2ff91)
---
 pkgs/by-name/wi/wivrn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index 90e5f717b5ec..facfe5364883 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -53,13 +53,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wivrn";
-  version = "26.2.2";
+  version = "26.2.3";
 
   src = fetchFromGitHub {
     owner = "wivrn";
     repo = "wivrn";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DC+oHQLH9GlN/iDdk8XdPp1wENU5ZuZ+CC0x/wOlyYM=";
+    hash = "sha256-pU7FYPp5wa0MK0ut/BfFlnUai8yMcylpWC0CoAExAio=";
   };
 
   monado = applyPatches {
