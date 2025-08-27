From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grype: 0.98.0 -> 0.99.0
Date: Wed, 27 Aug 2025 13:00:21 +0000
Message-ID: <437508.patch.0bfe237f1327@nixpkgs.nixlore.dev>
In-Reply-To: <437508@nixpkgs.nixlore.dev>
References: <437508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437508/commits/0bfe237f132775c470159bf6abf3937403ce839a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anchore/grype/compare/v0.98.0...v0.99.0

Changelog: https://github.com/anchore/grype/releases/tag/v0.99.0
---
 pkgs/by-name/gr/grype/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grype/package.nix b/pkgs/by-name/gr/grype/package.nix
index b8d838c04452..5b6931a5dde8 100644
--- a/pkgs/by-name/gr/grype/package.nix
+++ b/pkgs/by-name/gr/grype/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "grype";
-  version = "0.98.0";
+  version = "0.99.0";
 
   src = fetchFromGitHub {
     owner = "anchore";
     repo = "grype";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EJEQHi3N1O5rl0TWxRR/yUkZpbZv4++W7NbUbVEN8e8=";
+    hash = "sha256-izh8wmr5CsG8H4JFPtryxIydyNOYPyHjoZzonw7uQuU=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
 
   proxyVendor = true;
 
-  vendorHash = "sha256-dSIArK9m7oFu497/wpiiwLDLNk8IxNfYC3RHCQcMviM=";
+  vendorHash = "sha256-ecgi6TdR1T2RG3X7N/sYOOqgifPc7iXMPCVJCyNQOjk=";
 
   nativeBuildInputs = [ installShellFiles ];
 
