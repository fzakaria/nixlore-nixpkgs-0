From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfctl: 0.16.5 -> 0.16.6
Date: Sat, 07 Nov 2026 11:36:29 +0000
Message-ID: <584392.patch.44fdd8c70ad3@nixpkgs.nixlore.dev>
In-Reply-To: <584392@nixpkgs.nixlore.dev>
References: <584392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584392/commits/44fdd8c70ad383e961963ae4d7a81ad8c1060fc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tfctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tf/tfctl/package.nix b/pkgs/by-name/tf/tfctl/package.nix
index 6e259b0df01f..86a79d1612d3 100644
--- a/pkgs/by-name/tf/tfctl/package.nix
+++ b/pkgs/by-name/tf/tfctl/package.nix
@@ -9,14 +9,14 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "tfctl";
-  version = "0.16.5";
+  version = "0.16.6";
   src = fetchFromGitHub {
     owner = "flux-iac";
     repo = "tofu-controller";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I2gWdTJHmPXvuqomsoD2ufWdPGG95+8NNf6DOVw/W9c=";
+    hash = "sha256-0J3gDRKYkIwT6iKMIfGUz+dRocjXiYQHR3dsPknyJzs=";
   };
-  vendorHash = "sha256-6gwkIbvddIwKwvq7y6Oj90oMTeKgI0jDghLSQ1cVEe0=";
+  vendorHash = "sha256-49W9F4ILaliEPOipbEy9zzZjegY+VdIejgWLLLkCoos=";
 
   subPackages = [ "cmd/tfctl" ];
   ldflags = [
