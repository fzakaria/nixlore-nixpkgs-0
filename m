From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-pw: 2.7.1 -> 2.8.1
Date: Sun, 12 Apr 2026 09:32:50 +0000
Message-ID: <509220.patch.7b19f1f05a88@nixpkgs.nixlore.dev>
In-Reply-To: <509220@nixpkgs.nixlore.dev>
References: <509220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509220/commits/7b19f1f05a8840e76210301d01e6b89c1a020a3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-pw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-pw/package.nix b/pkgs/by-name/gi/git-pw/package.nix
index ee710113a09d..e844ec2e99c7 100644
--- a/pkgs/by-name/gi/git-pw/package.nix
+++ b/pkgs/by-name/gi/git-pw/package.nix
@@ -9,7 +9,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "git-pw";
-  version = "2.7.1";
+  version = "2.8.1";
   pyproject = true;
 
   env.PBR_VERSION = finalAttrs.version;
@@ -18,7 +18,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "getpatchwork";
     repo = "git-pw";
     tag = finalAttrs.version;
-    hash = "sha256-Ce+Nc2NZ42dIpeLg8OutD8ONxj1XRiNodGbTWlkK9qw=";
+    hash = "sha256-r9jdGweNiWSynjTy9HeZI93Bcnh7VOU0OpMZY7bSRWQ=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
