From: "Romain Gautier" <334432+mykiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] frankenphp: add mykiwi to maintainers
Date: Sun, 01 Nov 2026 22:02:58 +0000
Message-ID: <581970.patch.6de39aadb318@nixpkgs.nixlore.dev>
In-Reply-To: <581970@nixpkgs.nixlore.dev>
References: <581970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581970/commits/6de39aadb3188edacc95f20fc8b14688522fb277
X-GitHub-Login: mykiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/fr/frankenphp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frankenphp/package.nix b/pkgs/by-name/fr/frankenphp/package.nix
index e4ad1ee794ea..e7c862e1c719 100644
--- a/pkgs/by-name/fr/frankenphp/package.nix
+++ b/pkgs/by-name/fr/frankenphp/package.nix
@@ -125,7 +125,10 @@ buildGo127Module (finalAttrs: {
     homepage = "https://github.com/php/frankenphp";
     license = lib.licenses.mit;
     mainProgram = "frankenphp";
-    maintainers = [ lib.maintainers.piotrkwiecinski ];
+    maintainers = with lib.maintainers; [
+      piotrkwiecinski
+      mykiwi
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
