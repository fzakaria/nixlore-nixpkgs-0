From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fleeting-plugin-aws: 1.3.1 -> 1.3.2
Date: Wed, 11 Nov 2026 21:54:03 +0000
Message-ID: <586925.patch.62df661d5ed4@nixpkgs.nixlore.dev>
In-Reply-To: <586925@nixpkgs.nixlore.dev>
References: <586925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586925/commits/62df661d5ed423b9a0c2cab4e009d79a2b19da47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fleeting-plugin-aws/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fleeting-plugin-aws/package.nix b/pkgs/by-name/fl/fleeting-plugin-aws/package.nix
index 3729bfe8dba9..e7b29119b45c 100644
--- a/pkgs/by-name/fl/fleeting-plugin-aws/package.nix
+++ b/pkgs/by-name/fl/fleeting-plugin-aws/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "fleeting-plugin-aws";
-  version = "1.3.1";
+  version = "1.3.2";
 
   src = fetchFromGitLab {
     owner = "gitlab-org/fleeting/plugins";
     repo = "aws";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RrnABdWaySfWy+jpkGnJRsw30+Zq5i1+0LMtSCcod6s=";
+    hash = "sha256-qpWqoycF8VOHpW8Wz+W0fSL4XdDvIiVcu9NNOyuCkrA=";
   };
 
-  vendorHash = "sha256-3o/ycxNkV6gHzEOfS4fl8rYcWHBzG7dJfPZCEOoSiiM=";
+  vendorHash = "sha256-Cr0vOb2Hs+Wvrgsoapns2QtgPu+MdhI8fWC/UPHTHZU=";
 
   # Needed for "fleeting-plugin-aws -version" to not show "dev".
   #
