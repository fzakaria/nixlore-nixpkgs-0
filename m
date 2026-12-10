From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ergogen: 4.2.1 -> 4.3.0
Date: Thu, 10 Dec 2026 21:56:41 +0000
Message-ID: <600516.patch.3c0eea4cdd10@nixpkgs.nixlore.dev>
In-Reply-To: <600516@nixpkgs.nixlore.dev>
References: <600516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600516/commits/3c0eea4cdd1061f97db6667c3c3131cc0c2e4573
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ergogen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/er/ergogen/package.nix b/pkgs/by-name/er/ergogen/package.nix
index 169ac57f788e..7b078a7493a8 100644
--- a/pkgs/by-name/er/ergogen/package.nix
+++ b/pkgs/by-name/er/ergogen/package.nix
@@ -8,7 +8,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "ergogen";
-  version = "4.2.1";
+  version = "4.3.0";
 
   forceGitDeps = true;
 
@@ -16,10 +16,10 @@ buildNpmPackage (finalAttrs: {
     owner = "ergogen";
     repo = "ergogen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pddohqq08w/PpU3ZF3tCGSjUMLKnhCn/Db6WLKytjo0=";
+    hash = "sha256-FDwVzzjqOT9r/9yo4+0sXxiGxsFDs/12Q2loor4w4Jk=";
   };
 
-  npmDepsHash = "sha256-gSF4L4QiScW3ZaAm8QFCBGhbw7NhFe4gHWitN/OuQi4=";
+  npmDepsHash = "sha256-7fsoxRecgBGsxNRFwzN8hIq0HKbP5RvdEjYCrQFEeXg=";
 
   makeCacheWritable = true;
   dontNpmBuild = true;
