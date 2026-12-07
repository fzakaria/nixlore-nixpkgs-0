From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-runner: 19.5.3 -> 19.6.2
Date: Mon, 07 Dec 2026 09:09:52 +0000
Message-ID: <598666.patch.7e6e6a05c367@nixpkgs.nixlore.dev>
In-Reply-To: <598666@nixpkgs.nixlore.dev>
References: <598666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598666/commits/7e6e6a05c367388064bb2c55ee0565621d5f77b9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9a193faaf10d663a894d3c3ad96eea1be5305d01)
---
 pkgs/by-name/gi/gitlab-runner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
index 4ccc5692a3e2..16521c739b46 100644
--- a/pkgs/by-name/gi/gitlab-runner/package.nix
+++ b/pkgs/by-name/gi/gitlab-runner/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-runner";
-  version = "19.5.3";
+  version = "19.6.2";
 
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-runner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O7HAmoF3b3RdWgfxN+R6zgyvyidTwqzpV7xZd+CIBpU=";
+    hash = "sha256-LocwIb9BBiSIxFDFfKaw81ckrJGD3pdUUgr2s4+TThQ=";
   };
 
-  vendorHash = "sha256-Op1yK76t/v6zNn0D7hAf8QDdRPK0VcQP0Voy8Zt8J7c=";
+  vendorHash = "sha256-tUs0vvUX39pA/meBuhI9GGN000OX6nG0kohh7jtNoTk=";
 
   # For patchShebangs
   buildInputs = [ bash ];
