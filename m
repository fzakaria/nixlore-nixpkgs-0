From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goldilocks: 4.15.1 -> 4.16.3
Date: Tue, 17 Nov 2026 18:03:22 +0000
Message-ID: <589600.patch.91e25b01c8a9@nixpkgs.nixlore.dev>
In-Reply-To: <589600@nixpkgs.nixlore.dev>
References: <589600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589600/commits/91e25b01c8a921c57fbe4dfbb36c94e3114d52ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goldilocks/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goldilocks/package.nix b/pkgs/by-name/go/goldilocks/package.nix
index bae70461f31c..e2fc75814cf6 100644
--- a/pkgs/by-name/go/goldilocks/package.nix
+++ b/pkgs/by-name/go/goldilocks/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "goldilocks";
-  version = "4.15.1";
+  version = "4.16.3";
 
   src = fetchFromGitHub {
     owner = "FairwindsOps";
     repo = "goldilocks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ubfhj9pYSFpfWkYO1LkA+sW8wwh/dDgQnH91GhKMwKA=";
+    hash = "sha256-WeYpAbDPf1eal3m3n0AnpeN2mTqcjzWuMWXf9uZie8A=";
   };
 
-  vendorHash = "sha256-dtVNxumYkzWihfI42R7LuXLGtELg5EnxH9FUMCL4u/4=";
+  vendorHash = "sha256-SIqPB2W1vScH2r6OYD6qVecTdzhtyIaFM2gsHrocIOY=";
 
   __structuredAttrs = true;
 
