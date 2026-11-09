From: "Jochen Schalanda" <jochen@schalanda.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mise: 2026.10.17 -> 2026.11.5
Date: Mon, 09 Nov 2026 11:22:44 +0000
Message-ID: <585397.patch.c29c6ad5b63f@nixpkgs.nixlore.dev>
In-Reply-To: <585397@nixpkgs.nixlore.dev>
References: <585397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585397/commits/c29c6ad5b63f0dd6dad9ed4b1b011ea6f2560c26
X-GitHub-Login: joschi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mise/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 7186953339d8..ed9b6954c637 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -27,16 +27,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.10.17";
+  version = "2026.11.5";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3JBs2i+07hY27EpIrmbMu7D5p6rGV6wuerilx0BECjw=";
+    hash = "sha256-2Nqr+lv15D8onO5t8zvTLBz8sHh5oJLiGv8Pxk7aXMw=";
   };
 
-  cargoHash = "sha256-94BNmTVcJoY9ujO7boBzxMxaMy2tjLzpD+s+RLJxBEs=";
+  cargoHash = "sha256-LvS++s1IuTsUw9R4isgc/SnjduGtz4ncxJlBf1GMtkM=";
 
   nativeBuildInputs = [
     cmake
