From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zsh-z: 0-unstable-2021-02-15 -> 2.0.0
Date: Thu, 27 Aug 2026 16:01:06 +0000
Message-ID: <557095.patch.aa15f9606c4f@nixpkgs.nixlore.dev>
In-Reply-To: <557095@nixpkgs.nixlore.dev>
References: <557095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557095/commits/aa15f9606c4fc463e11345f295a3dc72a59c13cc
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-z/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-z/package.nix b/pkgs/by-name/zs/zsh-z/package.nix
index 65cd9aecf6be..753e560c42b2 100644
--- a/pkgs/by-name/zs/zsh-z/package.nix
+++ b/pkgs/by-name/zs/zsh-z/package.nix
@@ -4,15 +4,15 @@
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zsh-z";
-  version = "0-unstable-2021-02-15";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "agkozak";
     repo = "zsh-z";
-    rev = "595c883abec4682929ffe05eb2d088dd18e97557";
-    sha256 = "sha256-HnwUWqzwavh/Qox+siOe5lwTp7PBdiYx+9M0NMNFx00=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r12crTTTYRYztuTCz7/59d4ig/O1x+I7lvf4r+b2fFM=";
   };
 
   strictDeps = true;
@@ -30,4 +30,4 @@ stdenvNoCC.mkDerivation {
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.evalexpr ];
   };
-}
+})
