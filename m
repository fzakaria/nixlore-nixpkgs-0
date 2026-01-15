From: "zstg" <o0vckutt@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emacsPackages.opencode: init at 0.0.1
Date: Thu, 15 Jan 2026 07:07:01 +0000
Message-ID: <480269.patch.a94c64e8c28e@nixpkgs.nixlore.dev>
In-Reply-To: <480269@nixpkgs.nixlore.dev>
References: <480269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480269/commits/a94c64e8c28efff3d1f08c28383302ab916dd776
X-GitHub-Login: zstg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/opencode/package.nix               | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/opencode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/opencode/package.nix
index 44fe9e163c1c..df2d4295ed72 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/opencode/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/opencode/package.nix
@@ -1,7 +1,8 @@
-{ lib
-, emacs
-, emacsPackages
-, fetchgit
+{
+  lib,
+  emacs,
+  emacsPackages,
+  fetchgit,
 }:
 
 emacsPackages.melpaBuild (finalAttrs: {
@@ -14,7 +15,6 @@ emacsPackages.melpaBuild (finalAttrs: {
     sha256 = "sha256-+eJlOF4Fpm+dp5tqT6V7ktURF4BgEcKQkCkXChUiaPo=";
   };
 
-
   packageRequires = with emacsPackages; [
     magit
     markdown-mode
