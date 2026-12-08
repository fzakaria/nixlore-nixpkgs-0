From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-cli: 2.0.11 -> 2.0.12
Date: Tue, 08 Dec 2026 19:31:42 +0000
Message-ID: <599546.patch.ec56717dff8f@nixpkgs.nixlore.dev>
In-Reply-To: <599546@nixpkgs.nixlore.dev>
References: <599546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599546/commits/ec56717dff8ff86f2a198fc8b7df5a73d65007e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-cli/package.nix b/pkgs/by-name/mo/mongodb-cli/package.nix
index 543028f16b84..998e671f3b05 100644
--- a/pkgs/by-name/mo/mongodb-cli/package.nix
+++ b/pkgs/by-name/mo/mongodb-cli/package.nix
@@ -11,16 +11,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "mongodb-cli";
-  version = "2.0.11";
+  version = "2.0.12";
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "mongodb-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ECR2o4CafGnpAzMvLcYjBBEvMkU3xrbdFIa3hRyjzH4=";
+    hash = "sha256-RwRfJCibOpyP8yuxGiFTPGurq+VffWuy6nlu7UG3IiA=";
   };
 
-  vendorHash = "sha256-0bZ/JfNtFr26UvMnXPMSf36I7TBA53nzPig7MUzOOEI=";
+  vendorHash = "sha256-83RcJ0bAxYKpeZ4FDxN5UII5/+bWiW9JT/gktuWiMCA=";
 
   subPackages = [ "cmd/mongocli" ];
 
