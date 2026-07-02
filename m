From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autosuspend: add adamcstephens to maintainers
Date: Thu, 02 Jul 2026 13:48:40 +0000
Message-ID: <537809.patch.e8595bd3254a@nixpkgs.nixlore.dev>
In-Reply-To: <537809@nixpkgs.nixlore.dev>
References: <537809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537809/commits/e8595bd3254a89becb1a125dc8aac5955512f216
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/autosuspend.nix | 5 ++++-
 pkgs/by-name/au/autosuspend/package.nix     | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
index 8ac8ce96be31..29380a35347f 100644
--- a/nixos/modules/services/misc/autosuspend.nix
+++ b/nixos/modules/services/misc/autosuspend.nix
@@ -246,6 +246,9 @@ in
   };
 
   meta = {
-    maintainers = with maintainers; [ xlambein ];
+    maintainers = with maintainers; [
+      xlambein
+      adamcstephens
+    ];
   };
 }
diff --git a/pkgs/by-name/au/autosuspend/package.nix b/pkgs/by-name/au/autosuspend/package.nix
index b9b487b9cf01..12f264b4f860 100644
--- a/pkgs/by-name/au/autosuspend/package.nix
+++ b/pkgs/by-name/au/autosuspend/package.nix
@@ -100,6 +100,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     maintainers = with lib.maintainers; [
       bzizou
       anthonyroussel
+      adamcstephens
     ];
     mainProgram = "autosuspend";
     platforms = lib.platforms.linux;
