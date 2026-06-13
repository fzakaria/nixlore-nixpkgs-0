From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haylxon: 1.1.0 -> 1.2.1
Date: Sat, 13 Jun 2026 23:40:35 +0000
Message-ID: <531494.patch.c450563ca59f@nixpkgs.nixlore.dev>
In-Reply-To: <531494@nixpkgs.nixlore.dev>
References: <531494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531494/commits/c450563ca59f04a7830b981c8baf4225e3134ab5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haylxon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/haylxon/package.nix b/pkgs/by-name/ha/haylxon/package.nix
index aed45fbd2bb4..322533022029 100644
--- a/pkgs/by-name/ha/haylxon/package.nix
+++ b/pkgs/by-name/ha/haylxon/package.nix
@@ -6,15 +6,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "haylxon";
-  version = "1.1.0";
+  version = "1.2.1";
 
   src = fetchCrate {
     inherit (finalAttrs) version;
     pname = "hxn";
-    hash = "sha256-pNOMCltMIKLJ8dNDzVa7MShpAROzvqK65d37fj+VXLQ=";
+    hash = "sha256-L1Xd6u4B8DR9jR//FNloiOzzXiLnWP+580izP2NVvoY=";
   };
 
-  cargoHash = "sha256-3muxqWOYCNXcV6WEcUwtmn2fKudU0vJtNegr8Nf6x50=";
+  cargoHash = "sha256-aQSn3LT0gNQWXrPWVe/ulP446Dk9o1N0OGka3gGhNYg=";
 
   meta = {
     description = "Save screenshots of urls and webpages from terminal";
