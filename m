From: "Nikita Rudenko" <rudenkornk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: 1.18.28 -> 1.18.29
Date: Sun, 06 Sep 2026 16:26:40 +0000
Message-ID: <560598.patch.d91a239ca011@nixpkgs.nixlore.dev>
In-Reply-To: <560598@nixpkgs.nixlore.dev>
References: <560598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560598/commits/d91a239ca0118ff10ee22ba54f48929c38ab8114
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes the OpenAI Codex OAuth provider fix for openai/gpt-6-astra,
which was hidden from OpenAI subscription users by GPT version filtering.

Changelog: https://github.com/anomalyco/opencode/releases/tag/v1.18.29

Assisted-by: OpenCode (openai/gpt-6-astra)
---
 pkgs/by-name/op/opencode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index b6ad0704ec87..56ddd21c9b13 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -84,7 +84,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "1.18.28";
+  version = "1.18.29";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RuKE0unlDJThKpgnEyoR6X9k5bs6Jrv1zhQShSG2dc8=";
+    hash = "sha256-lCXlxTOhcX70jxJAbpolyGlIxQK2nst+6bFhq3Xzdmc=";
   };
 
   postPatch =
