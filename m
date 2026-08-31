From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-pup: 1.12.1 -> 1.15.2
Date: Mon, 31 Aug 2026 06:40:00 +0000
Message-ID: <558262.patch.6321bdc03451@nixpkgs.nixlore.dev>
In-Reply-To: <558262@nixpkgs.nixlore.dev>
References: <558262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558262/commits/6321bdc03451b8bc719f72f235406c558009b28f
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datadog-pup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
index e2dffda8e287..59ceb885e21d 100644
--- a/pkgs/by-name/da/datadog-pup/package.nix
+++ b/pkgs/by-name/da/datadog-pup/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "datadog-pup";
-  version = "1.12.1";
+  version = "1.15.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DataDog";
     repo = "pup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zq3XlBO70S3VUn7tky58/ObWHJSEhaaJVism1r614Fs=";
+    hash = "sha256-NM6a+NsnySmdSJxryRcggzo0gJmWraBopap9ScHHJR4=";
   };
 
-  cargoHash = "sha256-yBe5hmzy0oqgA9Nu0L2BNn17dr5mdvXLbvwdN7xHg3k=";
+  cargoHash = "sha256-OvHaeHhcKrYJgg6sMMnkVe1e7YfWpLEzUdEXQadlApw=";
 
   checkType = "debug";
   dontUseCargoParallelTests = true;
