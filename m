From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miracle-wm,nixosTests.miracle-wm: Remove OPNA2608 from meta.maintainers
Date: Sun, 20 Sep 2026 21:17:53 +0000
Message-ID: <565348.patch.ac82dac1babe@nixpkgs.nixlore.dev>
In-Reply-To: <565348@nixpkgs.nixlore.dev>
References: <565348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565348/commits/ac82dac1babe91276986b6dc90fd78cab7094c42
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multiple PRs have commits co-authored by Claude, but co-authorship gets squashed away on merge. No thanks!
---
 nixos/tests/miracle-wm.nix             | 2 +-
 pkgs/by-name/mi/miracle-wm/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/miracle-wm.nix b/nixos/tests/miracle-wm.nix
index 1ee8f42e69e5..cb51baba5d2a 100644
--- a/nixos/tests/miracle-wm.nix
+++ b/nixos/tests/miracle-wm.nix
@@ -3,7 +3,7 @@
   name = "miracle-wm";
 
   meta = {
-    maintainers = with lib.maintainers; [ OPNA2608 ];
+    maintainers = [ ];
   };
 
   nodes.machine =
diff --git a/pkgs/by-name/mi/miracle-wm/package.nix b/pkgs/by-name/mi/miracle-wm/package.nix
index b733d131b630..57e4a45f3c25 100644
--- a/pkgs/by-name/mi/miracle-wm/package.nix
+++ b/pkgs/by-name/mi/miracle-wm/package.nix
@@ -165,7 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/miracle-wm-org/miracle-wm/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     mainProgram = "miracle-wm";
-    maintainers = with lib.maintainers; [ OPNA2608 ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
