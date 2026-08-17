From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aasvg: 0.5.3 -> 0.5.7
Date: Mon, 17 Aug 2026 12:03:49 +0000
Message-ID: <553634.patch.1e4ebfd52a1a@nixpkgs.nixlore.dev>
In-Reply-To: <553634@nixpkgs.nixlore.dev>
References: <553634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553634/commits/1e4ebfd52a1a8da301b6867f952cf3e3b9558105
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aasvg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aa/aasvg/package.nix b/pkgs/by-name/aa/aasvg/package.nix
index a05fac08a9a3..5dd8cc6e7d23 100644
--- a/pkgs/by-name/aa/aasvg/package.nix
+++ b/pkgs/by-name/aa/aasvg/package.nix
@@ -8,13 +8,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "aasvg";
-  version = "0.5.3";
+  version = "0.5.7";
 
   src = fetchFromGitHub {
     owner = "martinthomson";
     repo = "aasvg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D3ompmRt9Mxmzr0TxFLBrSl/dNE986TZbOvfuyk9rJo=";
+    hash = "sha256-eM7wQfWroG5Kaqs6dLpwdNi8DC7K5x2NPnE7aOhtcvA=";
   };
 
   # the project has no dependencies
@@ -22,7 +22,7 @@ buildNpmPackage (finalAttrs: {
   forceEmptyCache = true;
   dontNpmBuild = true;
 
-  npmDepsHash = "sha256-FdVXR2Myit3GiA1/VXzHBRSihKAQlh+Zd1gzSMuYi6c=";
+  npmDepsHash = "sha256-S3ulEkkxc+kZqMX52f2wC4UBOnviuWsasRyHby9tTLs=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
