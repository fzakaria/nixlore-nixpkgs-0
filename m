From: "BoneWalk3r" <thecrimsonknight1230@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wivrn: 26.2.2 -> 26.2.3
Date: Sun, 22 Feb 2026 19:23:02 +0000
Message-ID: <493103.patch.30edf65aa340@nixpkgs.nixlore.dev>
In-Reply-To: <493103@nixpkgs.nixlore.dev>
References: <493103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493103/commits/30edf65aa3401273fed21ee0dd43f4cf0dd2ff91
X-GitHub-Login: BoneWalk3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wivrn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index b5e11b4383bc..31c85db4bb6f 100644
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
