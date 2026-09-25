From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pulumiPackages: add wrbbz as maintainer
Date: Fri, 25 Sep 2026 09:33:52 +0000
Message-ID: <566778.patch.a3ee88c8ae75@nixpkgs.nixlore.dev>
In-Reply-To: <566778@nixpkgs.nixlore.dev>
References: <566778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566778/commits/a3ee88c8ae750edc59394bd7f12c84e7891eb82d
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/plugins/pulumi-bun/package.nix | 11 +++++------
 pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix  |  1 +
 .../pu/pulumi/plugins/pulumi-nodejs/package.nix       |  3 ++-
 .../pu/pulumi/plugins/pulumi-python/package.nix       |  3 ++-
 4 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-bun/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-bun/package.nix
index 2d1fc8faacd3..f25f2a29e917 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-bun/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-bun/package.nix
@@ -39,11 +39,10 @@ symlinkJoin (finalAttrs: {
     description = "Language host for Pulumi programs written in TypeScript & JavaScript (Bun)";
     license = lib.licenses.asl20;
     mainProgram = "pulumi-language-bun";
-    maintainers =
-      with lib.maintainers;
-      lib.teams.pulumi.members
-      ++ [
-        niklasravnsborg
-      ];
+    maintainers = with lib.maintainers; [
+      niklasravnsborg
+      wrbbz
+    ];
+    teams = [ lib.teams.pulumi ];
   };
 })
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
index 101516cda4e5..617b00d41e70 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
@@ -38,6 +38,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       tie
       untio11
+      wrbbz
     ];
   };
 })
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
index 59fe359bbb0d..60b92210112a 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
@@ -51,6 +51,7 @@ buildGoModule (finalAttrs: {
     description = "Language host for Pulumi programs written in TypeScript & JavaScript (Node.js)";
     license = lib.licenses.asl20;
     mainProgram = "pulumi-language-nodejs";
-    maintainers = lib.teams.pulumi.members;
+    maintainers = [ lib.maintainers.wrbbz ];
+    teams = [ lib.teams.pulumi ];
   };
 })
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
index 96d074975b50..16ce0078a0e2 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
@@ -54,6 +54,7 @@ buildGoModule (finalAttrs: {
     description = "Language host for Pulumi programs written in Python";
     license = lib.licenses.asl20;
     mainProgram = "pulumi-language-python";
-    maintainers = lib.teams.pulumi.members;
+    maintainers = [ lib.maintainers.wrbbz ];
+    teams = [ lib.teams.pulumi ];
   };
 })
