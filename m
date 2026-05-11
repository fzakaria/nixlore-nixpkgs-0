From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irccat.meta.changelog: fix
Date: Mon, 11 May 2026 14:39:33 +0000
Message-ID: <519049.patch.9c5d0f7f9dd8@nixpkgs.nixlore.dev>
In-Reply-To: <519049@nixpkgs.nixlore.dev>
References: <519049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519049/commits/9c5d0f7f9dd80aa8bd56e12123b3a807f6476424
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/issues/514132
---
 pkgs/by-name/ir/irccat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ir/irccat/package.nix b/pkgs/by-name/ir/irccat/package.nix
index 7620581782e8..8790c3da87ca 100644
--- a/pkgs/by-name/ir/irccat/package.nix
+++ b/pkgs/by-name/ir/irccat/package.nix
@@ -19,7 +19,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/irccloud/irccat";
-    changelog = "https://github.com/irccloud/irccat/releases/tag/v${finalAttrs.version}0.4.11";
+    changelog = "https://github.com/irccloud/irccat/releases/tag/v${finalAttrs.version}";
     description = "Send events to IRC channels from scripts and other applications";
     mainProgram = "irccat";
     maintainers = with lib.maintainers; [ qyliss ];
