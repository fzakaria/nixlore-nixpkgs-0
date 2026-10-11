From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumiPackages.pulumi-java: 1.37.3 -> 1.39.0
Date: Sun, 11 Oct 2026 03:04:00 +0000
Message-ID: <572673.patch.565f6b4d3978@nixpkgs.nixlore.dev>
In-Reply-To: <572673@nixpkgs.nixlore.dev>
References: <572673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572673/commits/565f6b4d39788563fce1794dcb5d4104bee96780
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
index 10ff61abc48a..e51cbc782756 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pulumi-java";
-  version = "1.37.3";
+  version = "1.39.0";
 
   src = fetchFromGitHub {
     owner = "pulumi";
     repo = "pulumi-java";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yg/tiu2HzYMDexCgyBTLeAvfc5H9xpcDailiiypNuDw=";
+    hash = "sha256-H9fce2JIA1w2w0oFvQ4Zrl6XpS8T5AGylvhTJ7cIA2c=";
     fetchSubmodules = true;
   };
 
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
   ];
 
   sourceRoot = "source";
-  vendorHash = "sha256-806DuDvHx6R6fOpv/CPwd27q+RndsqdLVsLbhCPQpNY=";
+  vendorHash = "sha256-XIM1TU7iD1FAu2giS6W+/nH9mDy5gDdmYSZPunawyAg=";
 
   subPackages = [ "pkg/cmd/pulumi-language-java" ];
 
