From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terragrunt: 1.2.1 -> 1.2.4
Date: Fri, 04 Dec 2026 20:25:18 +0000
Message-ID: <597634.patch.bba6d5b7e6ae@nixpkgs.nixlore.dev>
In-Reply-To: <597634@nixpkgs.nixlore.dev>
References: <597634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597634/commits/bba6d5b7e6aed2173cca63ac4dddf141eaaf308f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terragrunt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index 5fd5a76ebcd9..0f61906bbe6b 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "terragrunt";
-  version = "1.2.1";
+  version = "1.2.4";
 
   src = fetchFromGitHub {
     owner = "gruntwork-io";
     repo = "terragrunt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/SCmPpso/ERvSqfuim8HvxHTIf9FtO4uIJUGzs9ZmqI=";
+    hash = "sha256-rw3Q7TDeFsLuBZzZiFswZ2QKVHtSEKF0ElNxU0uE/r4=";
   };
 
   nativeBuildInputs = [
@@ -26,7 +26,7 @@ buildGo127Module (finalAttrs: {
     make generate-mocks
   '';
 
-  vendorHash = "sha256-Ky0zyRPmbIVBQfTxtvQnerPH0nMHBmYSVy2YI3gNsxE=";
+  vendorHash = "sha256-mC+1Vll4viYsc0LVn7OJ/PmD7NX8U6UhEgvTpsO61i4=";
 
   excludedPackages = [ "test/flake" ];
 
