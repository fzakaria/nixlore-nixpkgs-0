From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wkg: 0.15.1 -> 0.16.1
Date: Thu, 20 Aug 2026 04:36:51 +0000
Message-ID: <554589.patch.4aa0189c4729@nixpkgs.nixlore.dev>
In-Reply-To: <554589@nixpkgs.nixlore.dev>
References: <554589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554589/commits/4aa0189c4729452362318a9f22209e4a85de8571
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wk/wkg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wk/wkg/package.nix b/pkgs/by-name/wk/wkg/package.nix
index d2256e7c0ec0..b11ad3521c32 100644
--- a/pkgs/by-name/wk/wkg/package.nix
+++ b/pkgs/by-name/wk/wkg/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wkg";
-  version = "0.15.1";
+  version = "0.16.1";
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = "wasm-pkg-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xWwhRqo/rRa+VPe2RqoZf77pf3YjqCdbOG8axme9oW4=";
+    hash = "sha256-bOspaM4RxU83Z3z9a29rYcbRPb9UyW4PXQAj3BE0A8s=";
   };
 
-  cargoHash = "sha256-L0KYEnmvTUI6GreuEDf6QzNkTHzsLo/U27RrSwF5sA4=";
+  cargoHash = "sha256-+ZBAagzPkg8rMNRSNsFIEmeIjBSx95q6AVFFjJp3wsM=";
 
   # A large number of tests require Internet access in order to function.
   doCheck = false;
