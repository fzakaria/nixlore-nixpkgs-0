From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] ghostfolio: 3.93.0 -> 3.99.0
Date: Wed, 11 Nov 2026 09:15:52 +0000
Message-ID: <586630.patch.2ae08a506c98@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/2ae08a506c9852c7f5d9537ae00737aebab2a186
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 76718e35d472b10da4593f32055bbc9900944edd)
---
 pkgs/by-name/gh/ghostfolio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghostfolio/package.nix b/pkgs/by-name/gh/ghostfolio/package.nix
index d2ff58719006..5095e8cb7594 100644
--- a/pkgs/by-name/gh/ghostfolio/package.nix
+++ b/pkgs/by-name/gh/ghostfolio/package.nix
@@ -12,13 +12,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "ghostfolio";
-  version = "3.93.0";
+  version = "3.99.0";
 
   src = fetchFromGitHub {
     owner = "ghostfolio";
     repo = "ghostfolio";
     tag = finalAttrs.version;
-    hash = "sha256-5ViGGHn8l/LNKrs4Lc7OckWBqj/rWl1HkSPdN2ncrLQ=";
+    hash = "sha256-dwCFldH4UeDD9/msi+BdfF35Oz6bHdGZtcefGCp2PXo=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -28,7 +28,7 @@ buildNpmPackage (finalAttrs: {
     '';
   };
 
-  npmDepsHash = "sha256-KzRn768ygEE5KOF758lqy4E9wrkH9i3wNLxJLPa7r2w=";
+  npmDepsHash = "sha256-9cZ5e+bk+CZ1CGgjf01aw45O/HMfefdoiNO+OLNgLgU=";
 
   postPatch = ''
     substituteInPlace replace.build.mjs \
