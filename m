From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubebuilder: 4.15.0 -> 4.16.0
Date: Thu, 10 Sep 2026 14:16:16 +0000
Message-ID: <561931.patch.d2bcf45e2041@nixpkgs.nixlore.dev>
In-Reply-To: <561931@nixpkgs.nixlore.dev>
References: <561931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561931/commits/d2bcf45e2041781819f663c8af5c20b7dcfeb792
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubebuilder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubebuilder/package.nix b/pkgs/by-name/ku/kubebuilder/package.nix
index 70db72337fe5..778b8837d1b1 100644
--- a/pkgs/by-name/ku/kubebuilder/package.nix
+++ b/pkgs/by-name/ku/kubebuilder/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubebuilder";
-  version = "4.15.0";
+  version = "4.16.0";
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = "kubebuilder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iTC5HY4E54YG+isSgW2515Kz83+khzANAml78z8EG88=";
+    hash = "sha256-u31HsZzVevNkXUYz1Q6EhBamleRq8ZjSuUeu2nPIWAU=";
   };
 
-  vendorHash = "sha256-7rXunagWkUWGL5v+xkmyLELwrIEuRVGPk4SK8/lotio=";
+  vendorHash = "sha256-E3Q+pVPFnqCzgJrX+AvM4IZNJitllRY4CV9vEDOgZfw=";
 
   subPackages = [
     "internal/cli/cmd"
