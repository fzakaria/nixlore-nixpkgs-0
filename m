From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] git-lfs: 3.8.0 -> 3.8.1
Date: Wed, 28 Oct 2026 17:23:57 +0000
Message-ID: <580144.patch.39a7f3a9151e@nixpkgs.nixlore.dev>
In-Reply-To: <580144@nixpkgs.nixlore.dev>
References: <580144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580144/commits/39a7f3a9151e6d2af05ff064e7a0a7e5e7c54ee0
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/git-lfs/git-lfs/releases/tag/v3.8.1

Fixes CVE-2026-69260, CVE-2026-69261, CVE-2026-105802, and CVE-2026-105803.

(cherry picked from commit b5c49274a9fa13185aab596e52ac00423a209a49)
---
 pkgs/by-name/gi/git-lfs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-lfs/package.nix b/pkgs/by-name/gi/git-lfs/package.nix
index fd618b0b93c5..77084339c959 100644
--- a/pkgs/by-name/gi/git-lfs/package.nix
+++ b/pkgs/by-name/gi/git-lfs/package.nix
@@ -12,17 +12,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-lfs";
-  version = "3.8.0";
+  version = "3.8.1";
 
   src = fetchFromGitHub {
     owner = "git-lfs";
     repo = "git-lfs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0EmIP0h1te5opicGAWJalPCxz2q42M5a0oHHt0QafDA=";
+    hash = "sha256-HqAzgnct0myRef8K95qdCNY9v8tDn0tHw1VbCpHuzjs=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-5N2ygwzxbSiTuwusCF9/wpcZsrNzPalbrEOLTs2ywII=";
+  vendorHash = "sha256-M8wYdEMYUrmEXPUCnSa4zL9/G4w/+CL+jXwmZDDNOrw=";
 
   nativeBuildInputs = [
     asciidoctor
