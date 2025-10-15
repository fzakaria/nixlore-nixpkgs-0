From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tektoncd-cli-pac: 0.38.0 -> 0.37.1
Date: Wed, 15 Oct 2025 04:29:21 +0000
Message-ID: <452154.patch.489d011d77ba@nixpkgs.nixlore.dev>
In-Reply-To: <452154@nixpkgs.nixlore.dev>
References: <452154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452154/commits/489d011d77ba1ee0e9c3a590a3f89e2485223a5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tektoncd-cli-pac/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tektoncd-cli-pac/package.nix b/pkgs/by-name/te/tektoncd-cli-pac/package.nix
index 718643366ae2..6f3e5011bfd4 100644
--- a/pkgs/by-name/te/tektoncd-cli-pac/package.nix
+++ b/pkgs/by-name/te/tektoncd-cli-pac/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "tektoncd-cli-pac";
-  version = "0.38.0";
+  version = "0.37.1";
 
   src = fetchFromGitHub {
     owner = "openshift-pipelines";
     repo = "pipelines-as-code";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ti2IVI6ECXOhSxeeW7ufD1XjsOtr1R2J5Beq/ADRHaA=";
+    hash = "sha256-LgEXxFBj8mnYAYJFunmH9Ip/T7NcU9uHoaxz4maBCxM=";
   };
 
   vendorHash = null;
