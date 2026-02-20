From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tektoncd-cli-pac: 0.41.1 -> 0.39.5
Date: Fri, 20 Feb 2026 16:45:36 +0000
Message-ID: <492517.patch.0d860af9ee0a@nixpkgs.nixlore.dev>
In-Reply-To: <492517@nixpkgs.nixlore.dev>
References: <492517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492517/commits/0d860af9ee0a796fd957f225798820e5c05cfcb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tektoncd-cli-pac/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tektoncd-cli-pac/package.nix b/pkgs/by-name/te/tektoncd-cli-pac/package.nix
index 77db033f4545..c839c9dd686c 100644
--- a/pkgs/by-name/te/tektoncd-cli-pac/package.nix
+++ b/pkgs/by-name/te/tektoncd-cli-pac/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "tektoncd-cli-pac";
-  version = "0.41.1";
+  version = "0.39.5";
 
   src = fetchFromGitHub {
     owner = "openshift-pipelines";
     repo = "pipelines-as-code";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZuYaYBSDpU2NCBssw+j3cP4jV6t+pCezFrQRQBS/zKk=";
+    hash = "sha256-9mV6dd6JrPinsPg8R6WmefJ0C4j2m2D4po1qfR3BW3M=";
   };
 
   vendorHash = null;
