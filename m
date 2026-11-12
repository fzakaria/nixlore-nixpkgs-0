From: "Anthony Rabbito" <arabbito@coreweave.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubebuilder: 4.15.0 -> 4.16.0
Date: Thu, 12 Nov 2026 16:08:05 +0000
Message-ID: <587255.patch.c87a11380a7d@nixpkgs.nixlore.dev>
In-Reply-To: <587255@nixpkgs.nixlore.dev>
References: <587255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587255/commits/c87a11380a7d4bdab0a0ca48ff38e6e96a19d57b
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubebuilder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubebuilder/package.nix b/pkgs/by-name/ku/kubebuilder/package.nix
index dc40eecbc977..9db2b5e1bd34 100644
--- a/pkgs/by-name/ku/kubebuilder/package.nix
+++ b/pkgs/by-name/ku/kubebuilder/package.nix
@@ -13,16 +13,16 @@
 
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
