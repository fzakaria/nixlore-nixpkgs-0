From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] {nixos/,tests/}bazarr: add diogotcorreia as maintainer
Date: Wed, 13 May 2026 06:11:01 +0000
Message-ID: <519655.patch.b9c82d9c90e9@nixpkgs.nixlore.dev>
In-Reply-To: <519655@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655/commits/b9c82d9c90e93ade27b86e46c009e2a927b95cc0
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/bazarr.nix | 5 ++++-
 nixos/tests/bazarr.nix                 | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
index 99ed265ce8a7..6d798b4213ef 100644
--- a/nixos/modules/services/misc/bazarr.nix
+++ b/nixos/modules/services/misc/bazarr.nix
@@ -92,5 +92,8 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ connor-grady ];
+  meta.maintainers = with lib.maintainers; [
+    connor-grady
+    diogotcorreia
+  ];
 }
diff --git a/nixos/tests/bazarr.nix b/nixos/tests/bazarr.nix
index 79b41eb85d2e..4e6f7fd86663 100644
--- a/nixos/tests/bazarr.nix
+++ b/nixos/tests/bazarr.nix
@@ -6,7 +6,10 @@ in
 {
   name = "bazarr";
 
-  meta.maintainers = with lib.maintainers; [ connor-grady ];
+  meta.maintainers = with lib.maintainers; [
+    connor-grady
+    diogotcorreia
+  ];
 
   nodes.machine =
     { pkgs, ... }:
