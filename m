From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-unwrapped: 0.12.6 -> 0.12.7
Date: Fri, 04 Dec 2026 15:21:32 +0000
Message-ID: <597541.patch.1f56de640002@nixpkgs.nixlore.dev>
In-Reply-To: <597541@nixpkgs.nixlore.dev>
References: <597541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597541/commits/1f56de64000216374491f815d14b380edc44ded1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/neovim/neovim/compare/v0.12.6...v0.12.7

Changelog: https://github.com/neovim/neovim/releases/tag/v0.12.7
(cherry picked from commit 60362cb394c9883adbd0843478d05524e26ada89)
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 5f7fd57e183b..05977ae5accb 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -103,7 +103,7 @@ stdenv.mkDerivation (
   in
   {
     pname = "neovim-unwrapped";
-    version = "0.12.6";
+    version = "0.12.7";
 
     __structuredAttrs = true;
 
@@ -111,7 +111,7 @@ stdenv.mkDerivation (
       owner = "neovim";
       repo = "neovim";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-lK1gbJyESMN3C/i8cyPFzzlJDYZHzEXugGhCwPVEbNk=";
+      hash = "sha256-KdOBWinLiOjmcWnHe6/3/1Uvz6OEX1c6DmoVNJ5NWDg=";
     };
 
     strictDeps = true;
