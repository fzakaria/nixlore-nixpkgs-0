From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solidtime-desktop: 0.0.42 -> 0.1.0
Date: Tue, 31 Mar 2026 16:41:58 +0000
Message-ID: <505399.patch.d13d86082768@nixpkgs.nixlore.dev>
In-Reply-To: <505399@nixpkgs.nixlore.dev>
References: <505399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505399/commits/d13d86082768dee747e1fee337fc1d25c654064f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solidtime-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solidtime-desktop/package.nix b/pkgs/by-name/so/solidtime-desktop/package.nix
index 5871d7ad6373..1bbdd816207d 100644
--- a/pkgs/by-name/so/solidtime-desktop/package.nix
+++ b/pkgs/by-name/so/solidtime-desktop/package.nix
@@ -11,13 +11,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "solidtime-desktop";
-  version = "0.0.42";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "solidtime-io";
     repo = "solidtime-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ve8hT+Gja2HawJ9G6aELxserOfTK7dRNnfdHpY3WUDU=";
+    hash = "sha256-p4QAhmHjOz7okX8lY9HQ7jx3AETYoBILfNrOdwnIXKo=";
   };
 
   nativeBuildInputs = [
@@ -27,7 +27,7 @@ buildNpmPackage (finalAttrs: {
     copyDesktopItems
   ];
 
-  npmDepsHash = "sha256-y4bO2Rcr+JXkS+q1EbSjg3nNd3GCrB8A+t9ePJsE2L4=";
+  npmDepsHash = "sha256-/zm876lpwCSronLBIuRJUieZEyJSRFSzFK5VjFQB9w0=";
 
   makeCacheWritable = true;
 
