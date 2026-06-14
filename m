From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plausible: drop xanderio and e1mo as maintainers
Date: Sun, 14 Jun 2026 16:27:06 +0000
Message-ID: <531711.patch.879bbeda6cc2@nixpkgs.nixlore.dev>
In-Reply-To: <531711@nixpkgs.nixlore.dev>
References: <531711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531711/commits/879bbeda6cc2ee6cd0fb01ee9299eedfc37f323b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9439a6d40466b594fbbc2213d1b91c84b2d8e9cd)
---
 nixos/modules/services/web-apps/plausible.nix | 5 +----
 nixos/tests/plausible.nix                     | 5 +----
 pkgs/by-name/pl/plausible/package.nix         | 5 +----
 3 files changed, 3 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
index 23510534a24d..8201cf3ddab7 100644
--- a/nixos/modules/services/web-apps/plausible.nix
+++ b/nixos/modules/services/web-apps/plausible.nix
@@ -330,9 +330,6 @@ in
     ];
   };
 
-  meta.maintainers = with lib.maintainers; [
-    e1mo
-    xanderio
-  ];
+  meta.maintainers = [ ];
   meta.doc = ./plausible.md;
 }
diff --git a/nixos/tests/plausible.nix b/nixos/tests/plausible.nix
index b7da2eb4bbb9..46efd032c251 100644
--- a/nixos/tests/plausible.nix
+++ b/nixos/tests/plausible.nix
@@ -2,10 +2,7 @@
 {
   name = "plausible";
   meta = {
-    maintainers = with lib.maintainers; [
-      e1mo
-      xanderio
-    ];
+    maintainers = [ ];
   };
 
   nodes.machine =
diff --git a/pkgs/by-name/pl/plausible/package.nix b/pkgs/by-name/pl/plausible/package.nix
index ed170e31d665..9bfa3cdf652d 100644
--- a/pkgs/by-name/pl/plausible/package.nix
+++ b/pkgs/by-name/pl/plausible/package.nix
@@ -185,10 +185,7 @@ beamPackages.mixRelease rec {
     changelog = "https://github.com/plausible/analytics/blob/${src.rev}/CHANGELOG.md";
     description = "Simple, open-source, lightweight (< 1 KB) and privacy-friendly web analytics alternative to Google Analytics";
     mainProgram = "plausible";
-    maintainers = with lib.maintainers; [
-      e1mo
-      xanderio
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
