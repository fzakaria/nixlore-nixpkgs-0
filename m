From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fasm: 1.73.32 -> 1.73.34
Date: Mon, 24 Nov 2025 12:37:25 +0000
Message-ID: <464569.patch.f4a61a299b49@nixpkgs.nixlore.dev>
In-Reply-To: <464569@nixpkgs.nixlore.dev>
References: <464569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464569/commits/f4a61a299b49c7e389c7144ebdfd504bee302de9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fasm/bin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/fasm/bin.nix b/pkgs/development/compilers/fasm/bin.nix
index 2b496cfb1fa4..186bdf12e07a 100644
--- a/pkgs/development/compilers/fasm/bin.nix
+++ b/pkgs/development/compilers/fasm/bin.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "fasm-bin";
-  version = "1.73.32";
+  version = "1.73.34";
 
   src = fetchurl {
     url = "https://flatassembler.net/fasm-${finalAttrs.version}.tgz";
-    hash = "sha256-WVXL4UNWXa9e7K3MSS0CXK3lczgog9V4XUoYChvvym8=";
+    hash = "sha256-bDSdbGBoymiSJ8/T46NWqoVfodqNAP9UWYdARjCLRuM=";
   };
 
   installPhase = ''
