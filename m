From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinty: 0.34.1 -> 0.35.0
Date: Thu, 29 Oct 2026 14:47:02 +0000
Message-ID: <580544.patch.418f63f61927@nixpkgs.nixlore.dev>
In-Reply-To: <580544@nixpkgs.nixlore.dev>
References: <580544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580544/commits/418f63f619277cf8ac694539caca0377f5fe6115
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tinty/package.nix b/pkgs/by-name/ti/tinty/package.nix
index b23c654fe7f8..3e7d64a5cdc8 100644
--- a/pkgs/by-name/ti/tinty/package.nix
+++ b/pkgs/by-name/ti/tinty/package.nix
@@ -6,7 +6,7 @@
   nix-update-script,
 }:
 let
-  version = "0.34.1";
+  version = "0.35.0";
 in
 rustPlatform.buildRustPackage {
   pname = "tinty";
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage {
     owner = "tinted-theming";
     repo = "tinty";
     tag = "v${version}";
-    hash = "sha256-DoF3blFlGe7hquRZTrhwC+gO0hqw7vAEslFv1A9RSrA=";
+    hash = "sha256-5K3U3FaE9naZTGQ7GuLddQwyjNCIAW/xPgt1Ym7H+IE=";
   };
 
-  cargoHash = "sha256-4+oPOPgPSVgGlvVj4s5qKvW5p630pJnXL5LpOI2IVQQ=";
+  cargoHash = "sha256-6Lkesm1qwNlMeAxErJqdYAgyOK3wRTvMHNxIGk8+91Q=";
 
   # Pretty much all tests require internet access
   doCheck = false;
