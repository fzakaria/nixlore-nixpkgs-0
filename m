From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfctl: 0.16.6 -> 0.17.0
Date: Thu, 19 Nov 2026 20:26:25 +0000
Message-ID: <590582.patch.61c0fe35efef@nixpkgs.nixlore.dev>
In-Reply-To: <590582@nixpkgs.nixlore.dev>
References: <590582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590582/commits/61c0fe35efeffa8f921a08651e43f92f1e776f20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tfctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tf/tfctl/package.nix b/pkgs/by-name/tf/tfctl/package.nix
index 86a79d1612d3..acc6995281ac 100644
--- a/pkgs/by-name/tf/tfctl/package.nix
+++ b/pkgs/by-name/tf/tfctl/package.nix
@@ -9,14 +9,14 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "tfctl";
-  version = "0.16.6";
+  version = "0.17.0";
   src = fetchFromGitHub {
     owner = "flux-iac";
     repo = "tofu-controller";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0J3gDRKYkIwT6iKMIfGUz+dRocjXiYQHR3dsPknyJzs=";
+    hash = "sha256-AdDxZnmcCllZwyfBAXRb4s+E6J5JZZXtahN9TIgpHn8=";
   };
-  vendorHash = "sha256-49W9F4ILaliEPOipbEy9zzZjegY+VdIejgWLLLkCoos=";
+  vendorHash = "sha256-pgvMftuiCOIWeRQQDW4WXuftogD8WFPL8tIgRkUdzu8=";
 
   subPackages = [ "cmd/tfctl" ];
   ldflags = [
