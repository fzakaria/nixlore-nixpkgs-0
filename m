From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] go_1_26: 1.26.8 -> 1.26.9
Date: Sun, 18 Oct 2026 05:20:38 +0000
Message-ID: <575490.patch.d676bac6b677@nixpkgs.nixlore.dev>
In-Reply-To: <575490@nixpkgs.nixlore.dev>
References: <575490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575490/commits/d676bac6b6774ffad5bd637558b83bfbb0a5d2ed
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://go.dev/doc/devel/release#go1.26.minor
diff: https://github.com/golang/go/compare/go1.26.8...go1.26.9
pre-announcement: https://groups.google.com/g/golang-announce/c/biAUFfa1XGU/m/7pVTbnGhAAAJ
(cherry picked from commit 1cd57097f12365a6a0ec8feb5f7071a95672ca4d)
---
 pkgs/development/compilers/go/1.26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
index 0a2708bba8da..46a433cbe573 100644
--- a/pkgs/development/compilers/go/1.26.nix
+++ b/pkgs/development/compilers/go/1.26.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.26.8";
+  version = "1.26.9";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-Tjm5jkL5RvoFrIvFtxh335fb23y7Gnd7VBZnrXEX/S4=";
+    hash = "sha256-lzXX3Ntls10/pXfwQGRzfAO4nPGitx5uaf4vPG+f1Mo=";
   };
 
   strictDeps = true;
