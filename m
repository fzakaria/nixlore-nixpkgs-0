From: "Romain Gautier" <334432+mykiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] symfony-cli: add mykiwi to maintainers
Date: Sun, 01 Nov 2026 22:02:59 +0000
Message-ID: <581970.patch.f9c7c425301d@nixpkgs.nixlore.dev>
In-Reply-To: <581970@nixpkgs.nixlore.dev>
References: <581970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581970/commits/f9c7c425301dd92196c08a350ed11195c5857580
X-GitHub-Login: mykiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sy/symfony-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/symfony-cli/package.nix b/pkgs/by-name/sy/symfony-cli/package.nix
index e2ebb0b5d7fa..44f667c5eb99 100644
--- a/pkgs/by-name/sy/symfony-cli/package.nix
+++ b/pkgs/by-name/sy/symfony-cli/package.nix
@@ -73,6 +73,9 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/symfony-cli/symfony-cli";
     license = lib.licenses.agpl3Plus;
     mainProgram = "symfony";
-    maintainers = with lib.maintainers; [ patka ];
+    maintainers = with lib.maintainers; [
+      patka
+      mykiwi
+    ];
   };
 })
