From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-remote-codecommit: 1.17 -> 1.18
Date: Thu, 03 Dec 2026 21:41:08 +0000
Message-ID: <597220.patch.06a0d4ced7c4@nixpkgs.nixlore.dev>
In-Reply-To: <597220@nixpkgs.nixlore.dev>
References: <597220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597220/commits/06a0d4ced7c4a97082cb8c5c8920c27572fc44d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-remote-codecommit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-remote-codecommit/package.nix b/pkgs/by-name/gi/git-remote-codecommit/package.nix
index ea6539a0e5b9..9b6666f536d2 100644
--- a/pkgs/by-name/gi/git-remote-codecommit/package.nix
+++ b/pkgs/by-name/gi/git-remote-codecommit/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "git-remote-codecommit";
-  version = "1.17";
+  version = "1.18";
   pyproject = true;
   disabled = !python3Packages.isPy3k;
 
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "aws";
     repo = "git-remote-codecommit";
     tag = finalAttrs.version;
-    hash = "sha256-8heI0Oyfhuvshedw+Eqmwd+e9cOHdDt4O588dplqv/k=";
+    hash = "sha256-gSgIfjhlxzzfbh4SZQMppOrypNNfgnLxkCEr7rvUklU=";
   };
 
   build-system = with python3Packages; [ setuptools ];
