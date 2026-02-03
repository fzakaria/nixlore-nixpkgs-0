From: "siphc" <ayfpan@ucla.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] maintainers: add siphc
Date: Tue, 03 Feb 2026 23:28:42 +0000
Message-ID: <486752.patch.7a1ee6d448ad@nixpkgs.nixlore.dev>
In-Reply-To: <486752@nixpkgs.nixlore.dev>
References: <486752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486752/commits/7a1ee6d448add3e01c0c1b80576ca10f7854bffb
X-GitHub-Login: siphc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e5d12e124cd5f35a812f7bf608282c3d12c7ea25)
---
 maintainers/maintainer-list.nix      | 6 ++++++
 pkgs/by-name/di/discordo/package.nix | 5 ++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 736a5d659b1b..7a9eb6050955 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24356,6 +24356,12 @@
     github = "siph";
     githubId = 6619112;
   };
+  siphc = {
+    name = "siphc";
+    github = "siphc";
+    githubId = 42943030;
+    email = "ayfpan@ucla.edu";
+  };
   sir4ur0n = {
     github = "sir4ur0n";
     githubId = 1204125;
diff --git a/pkgs/by-name/di/discordo/package.nix b/pkgs/by-name/di/discordo/package.nix
index 9b198022a739..a1c23deca917 100644
--- a/pkgs/by-name/di/discordo/package.nix
+++ b/pkgs/by-name/di/discordo/package.nix
@@ -55,7 +55,10 @@ buildGoModule (finalAttrs: {
     description = "Lightweight, secure, and feature-rich Discord terminal client";
     homepage = "https://github.com/ayn2op/discordo";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ arian-d ];
+    maintainers = with lib.maintainers; [
+      arian-d
+      siphc
+    ];
     mainProgram = "discordo";
   };
 })
