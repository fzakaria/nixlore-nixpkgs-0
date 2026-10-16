From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roadrunner: 3.0.0 -> 3.1.0
Date: Fri, 16 Oct 2026 19:19:35 +0000
Message-ID: <574944.patch.71a278a4e622@nixpkgs.nixlore.dev>
In-Reply-To: <574944@nixpkgs.nixlore.dev>
References: <574944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574944/commits/71a278a4e62296f4eb24bbc2f3acae08070a9dab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roadrunner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roadrunner/package.nix b/pkgs/by-name/ro/roadrunner/package.nix
index b5178bb2a3ba..b15bf029eaa3 100644
--- a/pkgs/by-name/ro/roadrunner/package.nix
+++ b/pkgs/by-name/ro/roadrunner/package.nix
@@ -9,13 +9,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "roadrunner";
-  version = "3.0.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "roadrunner-server";
     repo = "roadrunner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6x+K591t5zhHKk0ZBvpsdtH2qcuhmq2HCFXMoaodwY8=";
+    hash = "sha256-SQs/QOZ3j+PGS9iJ4TW/RmBWCZPxNxqnV5192FvEqxc=";
   };
 
   vendorHash = "sha256-LYHjx3ur1Qf0FPsndSKQNa04gursoAPv/Hdbt1+vsUg=";
