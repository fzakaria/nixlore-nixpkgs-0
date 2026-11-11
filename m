From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] snowemu: 1.5.0 -> 1.6.0
Date: Wed, 11 Nov 2026 21:32:43 +0000
Message-ID: <586912.patch.2b1bb8c6c005@nixpkgs.nixlore.dev>
In-Reply-To: <586912@nixpkgs.nixlore.dev>
References: <586912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586912/commits/2b1bb8c6c005dd12348b9cca97ce945614605e63
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/twvd/snow/releases/tag/v1.6.0
---
 pkgs/by-name/sn/snowemu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snowemu/package.nix b/pkgs/by-name/sn/snowemu/package.nix
index e6910989fa93..e1127efcfc72 100644
--- a/pkgs/by-name/sn/snowemu/package.nix
+++ b/pkgs/by-name/sn/snowemu/package.nix
@@ -21,7 +21,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "snowemu";
-  version = "1.5.0";
+  version = "1.6.0";
 
   __structuredAttrs = true;
 
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "twvd";
     repo = "snow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BA4uCuluSfIGXwBxE2X6Gke0ITsYEPzKoFDwx6jRYsk=";
+    hash = "sha256-aUHMITWs7zSFJBn1apg+y0/81KbBx0OneB9/Mh8Uy/M=";
     fetchSubmodules = true;
   };
 
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
 
-  cargoHash = "sha256-C7rCx0g77R+1f0la+j3pVW0bShGPdJD3btAIYg3yzMw=";
+  cargoHash = "sha256-w5l0dyisMrH+0CeG0P6cqD3ObSeD3cRE8CVPz4xXn/8=";
 
   env.CARGO_PROFILE_RELEASE_LTO = "fat";
 
