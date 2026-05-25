From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea-actions-runner: 1.0.3 -> 1.0.6
Date: Mon, 25 May 2026 22:16:42 +0000
Message-ID: <524219.patch.c0a9d51ad727@nixpkgs.nixlore.dev>
In-Reply-To: <524219@nixpkgs.nixlore.dev>
References: <524219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524219/commits/c0a9d51ad7274baf6bf959da9930f31934296408
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitea.com/gitea/runner/releases/tag/v1.0.6
https://gitea.com/gitea/runner/releases/tag/v1.0.5
https://gitea.com/gitea/runner/releases/tag/v1.0.4
---
 pkgs/by-name/gi/gitea-actions-runner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitea-actions-runner/package.nix b/pkgs/by-name/gi/gitea-actions-runner/package.nix
index 6f8dc249f6f4..d8322f1d8d7b 100644
--- a/pkgs/by-name/gi/gitea-actions-runner/package.nix
+++ b/pkgs/by-name/gi/gitea-actions-runner/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitea-actions-runner";
-  version = "1.0.3";
+  version = "1.0.6";
 
   src = fetchFromGitea {
     domain = "gitea.com";
     owner = "gitea";
     repo = "runner";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-p6NdkQiZiEeuQjJp3CKTayStZlyk3d1XGigSI5uuLp0=";
+    hash = "sha256-kSiyalNcR3puGn3uC51GSEOgRTQ/bt64Q4+3GFKvGDM=";
   };
 
-  vendorHash = "sha256-T1T5ZpGqGmipIkTWlYxlsLdAthW8bhcAvr0xyZ74+wQ=";
+  vendorHash = "sha256-Az8BPGoI4dsun0ZOl1pxxYFpZ7b2oC+0UA115ZkNh9k=";
 
   # Tests require network access (artifactcache tests try to determine outbound IP)
   doCheck = false;
