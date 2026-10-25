From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syft: 1.54.1 -> 1.55.0
Date: Sun, 25 Oct 2026 03:53:18 +0000
Message-ID: <578618.patch.91314e522919@nixpkgs.nixlore.dev>
In-Reply-To: <578618@nixpkgs.nixlore.dev>
References: <578618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578618/commits/91314e522919286e0ff48f4d6bf0e5ecb1f1e27a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syft/package.nix b/pkgs/by-name/sy/syft/package.nix
index 082451317bf5..59deebcea353 100644
--- a/pkgs/by-name/sy/syft/package.nix
+++ b/pkgs/by-name/sy/syft/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "syft";
-  version = "1.54.1";
+  version = "1.55.0";
 
   src = fetchFromGitHub {
     owner = "anchore";
     repo = "syft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pAU2sKOIrFu2aN/8Mx77BNN1V5zJC48sGGAGekxeRM4=";
+    hash = "sha256-Zq9a0hnrCuuDVdDc/x6wqRKb9olPMTpelbjWsUqNhbo=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
   # hash mismatch with darwin
   proxyVendor = true;
 
-  vendorHash = "sha256-kuaainpTzReOPZrbCjBWulZkAT8RxyuSR/YjHQKJook=";
+  vendorHash = "sha256-2e4GtAEf5J3hXdUEU2D24s3yMNqnTyGPYlksds6PXlo=";
 
   nativeBuildInputs = [ installShellFiles ];
 
