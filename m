From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] namespace-cli: 0.0.600 -> 0.0.602
Date: Thu, 03 Dec 2026 12:40:32 +0000
Message-ID: <597047.patch.7d114dac3363@nixpkgs.nixlore.dev>
In-Reply-To: <597047@nixpkgs.nixlore.dev>
References: <597047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597047/commits/7d114dac3363364f6279139280030e8f58880502
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/namespace-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/namespace-cli/package.nix b/pkgs/by-name/na/namespace-cli/package.nix
index b5cdfed10c38..8c903b349a84 100644
--- a/pkgs/by-name/na/namespace-cli/package.nix
+++ b/pkgs/by-name/na/namespace-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "namespace-cli";
-  version = "0.0.600";
+  version = "0.0.602";
 
   src = fetchFromGitHub {
     owner = "namespacelabs";
     repo = "foundation";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8eaE051rqPNydnPnU9WqFmJG20pZ5o2v85MiNGkdTqw=";
+    hash = "sha256-HfLdGs6pAsaTuWUEWvsct5j2cKzCiXUdSAcfX5ukNBk=";
   };
 
-  vendorHash = "sha256-yB+xEBQomgE89SGzqQ/YmPnoM1wKJG6r+ieYM+8tdqk=";
+  vendorHash = "sha256-5dWuuF8gyjs5DMGqtZriozC4rDgrub4zN4cHVQ8HxkY=";
 
   subPackages = [
     "cmd/nsc"
