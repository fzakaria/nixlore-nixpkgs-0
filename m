From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syft: 1.51.0 -> 1.51.1
Date: Fri, 28 Aug 2026 01:54:59 +0000
Message-ID: <557222.patch.e4deb3f803c0@nixpkgs.nixlore.dev>
In-Reply-To: <557222@nixpkgs.nixlore.dev>
References: <557222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557222/commits/e4deb3f803c070097380873c0a4f8d1ec9cd1c69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syft/package.nix b/pkgs/by-name/sy/syft/package.nix
index b97b96f8289a..55f0df61d328 100644
--- a/pkgs/by-name/sy/syft/package.nix
+++ b/pkgs/by-name/sy/syft/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "syft";
-  version = "1.51.0";
+  version = "1.51.1";
 
   src = fetchFromGitHub {
     owner = "anchore";
     repo = "syft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+g8mSkx21B706LBHlPcnn3j6kaqZ5zbrZJVIOi42M/Y=";
+    hash = "sha256-ezxZf+zZtcstn3sxjC4x/Gf9DjGKP8FKZduNLB/yG2c=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
   # hash mismatch with darwin
   proxyVendor = true;
 
-  vendorHash = "sha256-zHPzr9cXQeHJYSJ062gZHvWpS/HIVj7wK13aKyITURs=";
+  vendorHash = "sha256-iyQ2OsjpNj6q+nrxvWFkFtjdXsMhjhAQIWTg6xm+RgA=";
 
   nativeBuildInputs = [ installShellFiles ];
 
