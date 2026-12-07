From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-swap: 279 -> 280
Date: Mon, 07 Dec 2026 21:48:11 +0000
Message-ID: <598946.patch.fcfde30725f6@nixpkgs.nixlore.dev>
In-Reply-To: <598946@nixpkgs.nixlore.dev>
References: <598946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598946/commits/fcfde30725f6f433394c8a060596a2f9d3e993f3
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://www.github.com/mostlygeek/llama-swap/compare/v279...v280

Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v280
---
 pkgs/by-name/ll/llama-swap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
index 327f3e759db0..cce9d0999132 100644
--- a/pkgs/by-name/ll/llama-swap/package.nix
+++ b/pkgs/by-name/ll/llama-swap/package.nix
@@ -21,7 +21,7 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "llama-swap";
-  version = "279";
+  version = "280";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ buildGo127Module (finalAttrs: {
     owner = "mostlygeek";
     repo = "llama-swap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HU121B0nnbhuFB7IPWU8k3GKDJ2FC/Y3hM9Lf+HjUHY=";
+    hash = "sha256-6rN/iTjQvxPFrZxHGfgh82dJowmumlG+hASr/HCMrj0=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
