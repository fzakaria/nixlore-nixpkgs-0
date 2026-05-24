From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neil: 0.3.69 -> 0.3.70
Date: Sun, 24 May 2026 14:36:45 +0000
Message-ID: <523632.patch.bc9e6b903027@nixpkgs.nixlore.dev>
In-Reply-To: <523632@nixpkgs.nixlore.dev>
References: <523632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523632/commits/bc9e6b90302774db4b46137172ab1b1995da49b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neil/package.nix b/pkgs/by-name/ne/neil/package.nix
index 17b6d0571b98..5301213efb07 100644
--- a/pkgs/by-name/ne/neil/package.nix
+++ b/pkgs/by-name/ne/neil/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "neil";
-  version = "0.3.69";
+  version = "0.3.70";
 
   src = fetchFromGitHub {
     owner = "babashka";
     repo = "neil";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NRuWRZRh93lQjfi3C+gliixZYAZ/JZRMZJbcPv29YFI=";
+    hash = "sha256-fuVZrv85PZQBM6mb7EWvvIfY3uoPY3VicY2QE8T9I3U=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
