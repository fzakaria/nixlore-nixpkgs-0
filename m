From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyan-skillfish-governor-smu: 0.4.12 -> 0.4.13
Date: Mon, 21 Sep 2026 23:23:34 +0000
Message-ID: <565674.patch.6f5e900c6574@nixpkgs.nixlore.dev>
In-Reply-To: <565674@nixpkgs.nixlore.dev>
References: <565674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565674/commits/6f5e900c657426f8fc79a6a0b99aa70596871e4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyan-skillfish-governor-smu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyan-skillfish-governor-smu/package.nix b/pkgs/by-name/cy/cyan-skillfish-governor-smu/package.nix
index 25b1970b3c96..7c2806dd216c 100644
--- a/pkgs/by-name/cy/cyan-skillfish-governor-smu/package.nix
+++ b/pkgs/by-name/cy/cyan-skillfish-governor-smu/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cyan-skillfish-governor-smu";
-  version = "0.4.12";
+  version = "0.4.13";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "filippor";
     repo = "cyan-skillfish-governor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yer2MlLnj9lx2cEBeYqAktbx0BqQEK/eFPiga5gXCr8=";
+    hash = "sha256-EloJJiCmwGDYSyDPQOd3T7AtQp9M2ILkWg6oqOHHJWg=";
   };
 
   cargoHash = "sha256-zlAVGLGnub2Gc0Bkzb5GU9NBAJ2YWLhIG8JOa+1wHx8=";
