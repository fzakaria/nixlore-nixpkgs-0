From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syft: 1.55.0 -> 1.56.0
Date: Thu, 05 Nov 2026 18:35:27 +0000
Message-ID: <583722.patch.dbd32aaa2864@nixpkgs.nixlore.dev>
In-Reply-To: <583722@nixpkgs.nixlore.dev>
References: <583722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583722/commits/dbd32aaa2864c7ae099c1e55b17d052f7eb60b03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syft/package.nix b/pkgs/by-name/sy/syft/package.nix
index 59deebcea353..cd736403f2e3 100644
--- a/pkgs/by-name/sy/syft/package.nix
+++ b/pkgs/by-name/sy/syft/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "syft";
-  version = "1.55.0";
+  version = "1.56.0";
 
   src = fetchFromGitHub {
     owner = "anchore";
     repo = "syft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zq9a0hnrCuuDVdDc/x6wqRKb9olPMTpelbjWsUqNhbo=";
+    hash = "sha256-oQAEvZnFn3dKgrCI+CtLs7Bw20y5T0X/NgWoaelkwhI=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
   # hash mismatch with darwin
   proxyVendor = true;
 
-  vendorHash = "sha256-2e4GtAEf5J3hXdUEU2D24s3yMNqnTyGPYlksds6PXlo=";
+  vendorHash = "sha256-eM4RDLcHRoREVmsua4sJMqsH/LZFGzgQBYqIw0XKwdI=";
 
   nativeBuildInputs = [ installShellFiles ];
 
