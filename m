From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matterjs-server: add myself as a maintainer
Date: Sat, 06 Jun 2026 16:01:26 +0000
Message-ID: <528858.patch.cfad978796f5@nixpkgs.nixlore.dev>
In-Reply-To: <528858@nixpkgs.nixlore.dev>
References: <528858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528858/commits/cfad978796f5f7c36dc180f3ab40227c214bca5f
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/home-automation/matterjs-server.nix | 5 ++++-
 pkgs/by-name/ma/matterjs-server/package.nix                | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/home-automation/matterjs-server.nix b/nixos/modules/services/home-automation/matterjs-server.nix
index e6cfd2dbcfb3..874572600712 100644
--- a/nixos/modules/services/home-automation/matterjs-server.nix
+++ b/nixos/modules/services/home-automation/matterjs-server.nix
@@ -123,5 +123,8 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ kranzes ];
+  meta.maintainers = with lib.maintainers; [
+    kranzes
+    marie
+  ];
 }
diff --git a/pkgs/by-name/ma/matterjs-server/package.nix b/pkgs/by-name/ma/matterjs-server/package.nix
index 45afc8f9c4cc..0131f27d05ff 100644
--- a/pkgs/by-name/ma/matterjs-server/package.nix
+++ b/pkgs/by-name/ma/matterjs-server/package.nix
@@ -72,7 +72,10 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://github.com/matter-js/matterjs-server";
     changelog = "https://github.com/matter-js/matterjs-server/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ kranzes ];
+    maintainers = with lib.maintainers; [
+      kranzes
+      marie
+    ];
     mainProgram = "matterjs-server";
     platforms = lib.platforms.linux;
   };
