From: "Bill Thiede" <git@xinu.tv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea-actions-runner: 0.2.12 -> 0.2.13
Date: Sun, 14 Sep 2025 18:30:56 +0000
Message-ID: <442974.patch.804200e92c96@nixpkgs.nixlore.dev>
In-Reply-To: <442974@nixpkgs.nixlore.dev>
References: <442974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442974/commits/804200e92c968e44abcb7860783c9c181b19735e
X-GitHub-Login: wathiede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://gitea.com/gitea/act_runner/releases/tag/v0.2.13
---
 pkgs/by-name/gi/gitea-actions-runner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitea-actions-runner/package.nix b/pkgs/by-name/gi/gitea-actions-runner/package.nix
index 08338d917e2d..a934276ed32b 100644
--- a/pkgs/by-name/gi/gitea-actions-runner/package.nix
+++ b/pkgs/by-name/gi/gitea-actions-runner/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitea-actions-runner";
-  version = "0.2.12";
+  version = "0.2.13";
 
   src = fetchFromGitea {
     domain = "gitea.com";
     owner = "gitea";
     repo = "act_runner";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-z/wEs110Y2IZ2Jm6bayxlD2sjyl2V/v+gP6l9pwGi5o=";
+    hash = "sha256-S0pZddExNw4RQvigWJh4r1CPDS+eOCa1n/8278J3wR4=";
   };
 
-  vendorHash = "sha256-HuiL6OLShSeGtHb4dOeOFOpOgl55s3x18uYgM4X8G7M=";
+  vendorHash = "sha256-F+rFv0s/GBY3InWiofk3MCADfyauAmL/TpilWhZB5vE=";
 
   ldflags = [
     "-s"
