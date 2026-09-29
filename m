From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumiPackages.pulumi-java: 1.37.2 -> 1.37.3
Date: Tue, 29 Sep 2026 23:00:57 +0000
Message-ID: <568417.patch.9f1125343aaa@nixpkgs.nixlore.dev>
In-Reply-To: <568417@nixpkgs.nixlore.dev>
References: <568417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568417/commits/9f1125343aaa187fc2adee7d0d68cf83940c5625
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
index 2a6ac1eeb83c..10ff61abc48a 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pulumi-java";
-  version = "1.37.2";
+  version = "1.37.3";
 
   src = fetchFromGitHub {
     owner = "pulumi";
     repo = "pulumi-java";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tOon5LXGx6rr8epJ1PY7slAllG2jv84i8OrvaA4fcmE=";
+    hash = "sha256-yg/tiu2HzYMDexCgyBTLeAvfc5H9xpcDailiiypNuDw=";
     fetchSubmodules = true;
   };
 
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
   ];
 
   sourceRoot = "source";
-  vendorHash = "sha256-Gr1gO7t5Pv1hb9uifAWEmxtVycjyEg2aFysDEBuSx0w=";
+  vendorHash = "sha256-806DuDvHx6R6fOpv/CPwd27q+RndsqdLVsLbhCPQpNY=";
 
   subPackages = [ "pkg/cmd/pulumi-language-java" ];
 
