From: "Noam Lewis" <sinelaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fresh-editor: add sinelaw to maintainers
Date: Thu, 22 Oct 2026 17:52:13 +0000
Message-ID: <577474.patch.300a16723e55@nixpkgs.nixlore.dev>
In-Reply-To: <577474@nixpkgs.nixlore.dev>
References: <577474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577474/commits/300a16723e551c4bf7893a747d2a19245853eb62
X-GitHub-Login: sinelaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sinelaw is the upstream author of fresh.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/fr/fresh-editor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
index e78f441f43e8..ca6ad235715b 100644
--- a/pkgs/by-name/fr/fresh-editor/package.nix
+++ b/pkgs/by-name/fr/fresh-editor/package.nix
@@ -83,6 +83,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       chillcicada
       dwt
       randoneering
+      sinelaw
     ];
     mainProgram = "fresh";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
