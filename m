From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parallel-disk-usage: 0.24.0 -> 0.24.1
Date: Sat, 28 Nov 2026 22:30:02 +0000
Message-ID: <594752.patch.5790d337d4e4@nixpkgs.nixlore.dev>
In-Reply-To: <594752@nixpkgs.nixlore.dev>
References: <594752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594752/commits/5790d337d4e4900e92a5d8e10300317174836abe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1f349f1096ad14db0f0c1778b6f905a49b9365db)
---
 pkgs/by-name/pa/parallel-disk-usage/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/parallel-disk-usage/package.nix b/pkgs/by-name/pa/parallel-disk-usage/package.nix
index c6199ee19f2c..3455af2e78aa 100644
--- a/pkgs/by-name/pa/parallel-disk-usage/package.nix
+++ b/pkgs/by-name/pa/parallel-disk-usage/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "parallel-disk-usage";
-  version = "0.24.0";
+  version = "0.24.1";
 
   src = fetchFromGitHub {
     owner = "KSXGitHub";
     repo = "parallel-disk-usage";
     tag = finalAttrs.version;
-    hash = "sha256-fxEiZGdBUYmPcTPDpcwlB8xYcA/zC+HBspNAUpg0Rgg=";
+    hash = "sha256-kfqmwb8MScETGEImjCF6w6tnn5D3oomJ7H9GMoUkus4=";
   };
 
-  cargoHash = "sha256-goPN4O2HfSqyzfvJ8c6NqHSA3+S54tE8SgiYoAaeUW4=";
+  cargoHash = "sha256-DYlX8+nPPPo9Mk/HxWYTFKrR8vRTsUTImN0Seq3hQU0=";
 
   nativeBuildInputs = [ installShellFiles ];
 
