From: "Romain Gautier" <334432+mykiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] phpPackages.castor: add mykiwi to maintainers
Date: Sun, 01 Nov 2026 22:03:00 +0000
Message-ID: <581970.patch.c6fcec5e0c5a@nixpkgs.nixlore.dev>
In-Reply-To: <581970@nixpkgs.nixlore.dev>
References: <581970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581970/commits/c6fcec5e0c5a9dd6b0f900217e0f98b68b922363
X-GitHub-Login: mykiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/php-packages/castor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/castor/default.nix b/pkgs/development/php-packages/castor/default.nix
index 2fc870a0194c..7874460dd9af 100644
--- a/pkgs/development/php-packages/castor/default.nix
+++ b/pkgs/development/php-packages/castor/default.nix
@@ -51,7 +51,7 @@ php.buildComposerProject2 (finalAttrs: {
     description = "DX oriented task runner and command launcher built with PHP";
     homepage = "https://github.com/jolicode/castor";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ mykiwi ];
     mainProgram = "castor";
     broken = lib.versionOlder php.version "8.4";
   };
