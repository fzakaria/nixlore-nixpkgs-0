From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rea: 6.10.1 -> 7.0.0
Date: Sun, 06 Dec 2026 05:09:48 +0000
Message-ID: <598207.patch.b835fc9401a8@nixpkgs.nixlore.dev>
In-Reply-To: <598207@nixpkgs.nixlore.dev>
References: <598207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598207/commits/b835fc9401a82d8f99f1143512a4f73b06d3e5b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rea/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
index df67501890fc..2e3497ba0dc7 100644
--- a/pkgs/by-name/re/rea/package.nix
+++ b/pkgs/by-name/re/rea/package.nix
@@ -8,7 +8,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "rea";
-  version = "6.10.1";
+  version = "7.0.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildNpmPackage (finalAttrs: {
     owner = "morluto";
     repo = "rea";
     tag = "rea-agents-${finalAttrs.version}";
-    hash = "sha256-2ulhZ2GXe1xOHKLNuJo9mTivy4OTiWP9VLHEXnpn5YI=";
+    hash = "sha256-+DA+CxBJEP01art536xBq9KLHjry7EulyO2Y1nPtB1k=";
   };
 
-  npmDepsHash = "sha256-cXQSwTmmu0sDcnFjpmdmaj01PU6gB0UZ+kp0T8EHKH4=";
+  npmDepsHash = "sha256-byW3BYgr6QA34y3ohF+fACw9cmPDImS1JrebCbfT2oA=";
 
   npmFlags = [ "--ignore-scripts" ];
 
