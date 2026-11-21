From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostfolio: 3.99.0 -> 3.100.0
Date: Sat, 21 Nov 2026 07:16:48 +0000
Message-ID: <591192.patch.eebe812b0603@nixpkgs.nixlore.dev>
In-Reply-To: <591192@nixpkgs.nixlore.dev>
References: <591192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591192/commits/eebe812b0603048a90356bcd3996aefc1e61e8b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghostfolio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghostfolio/package.nix b/pkgs/by-name/gh/ghostfolio/package.nix
index 5095e8cb7594..9b590da669eb 100644
--- a/pkgs/by-name/gh/ghostfolio/package.nix
+++ b/pkgs/by-name/gh/ghostfolio/package.nix
@@ -12,13 +12,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "ghostfolio";
-  version = "3.99.0";
+  version = "3.100.0";
 
   src = fetchFromGitHub {
     owner = "ghostfolio";
     repo = "ghostfolio";
     tag = finalAttrs.version;
-    hash = "sha256-dwCFldH4UeDD9/msi+BdfF35Oz6bHdGZtcefGCp2PXo=";
+    hash = "sha256-QmjganNelRxqu1R1E47NdLDXh59EkAsjk6Ip5blla4k=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -28,7 +28,7 @@ buildNpmPackage (finalAttrs: {
     '';
   };
 
-  npmDepsHash = "sha256-9cZ5e+bk+CZ1CGgjf01aw45O/HMfefdoiNO+OLNgLgU=";
+  npmDepsHash = "sha256-uSWdPSNE3/vnJZD8Yav5rOP1kzCo6gfbOHT5onS0SWU=";
 
   postPatch = ''
     substituteInPlace replace.build.mjs \
