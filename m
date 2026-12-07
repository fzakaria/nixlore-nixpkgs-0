From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terragrunt-atlantis-config: 1.26.3 -> 1.26.5
Date: Mon, 07 Dec 2026 15:25:57 +0000
Message-ID: <598801.patch.5579ee633aef@nixpkgs.nixlore.dev>
In-Reply-To: <598801@nixpkgs.nixlore.dev>
References: <598801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598801/commits/5579ee633aefd94b27fb1d8278669adb95df8cd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terragrunt-atlantis-config/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt-atlantis-config/package.nix b/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
index 836d72cdcecf..8636f26f675e 100644
--- a/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
+++ b/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terragrunt-atlantis-config";
-  version = "1.26.3";
+  version = "1.26.5";
 
   src = fetchFromGitHub {
     owner = "dbccompany";
     repo = "terragrunt-atlantis-config";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MR+r1FEF1805SggIanM8S9N0/L8YuU8OA9vW0S0ZfVg=";
+    hash = "sha256-/VsFs0u38xKrV6SEpINnUwInvQycyVmKn58kbSGhobA=";
   };
 
   vendorHash = "sha256-K+K0PhgD+TnyNt0LkTu8DhbFlsDwb6QDzq+GU6u3bhw=";
