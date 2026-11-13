From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-backup: 0.66.0 -> 0.68.0
Date: Fri, 13 Nov 2026 23:08:56 +0000
Message-ID: <587883.patch.2076795712f6@nixpkgs.nixlore.dev>
In-Reply-To: <587883@nixpkgs.nixlore.dev>
References: <587883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587883/commits/2076795712f60662b91e06b95152af1c1b5ddf12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-backup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/github-backup/package.nix b/pkgs/by-name/gi/github-backup/package.nix
index 0a465643fcec..2554440992b4 100644
--- a/pkgs/by-name/gi/github-backup/package.nix
+++ b/pkgs/by-name/gi/github-backup/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "github-backup";
-  version = "0.66.0";
+  version = "0.68.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "josegonzalez";
     repo = "python-github-backup";
     tag = finalAttrs.version;
-    hash = "sha256-emVs9p2cBWG9TCVY0sewx0HW+mB8ExIoFaSVk66u+h0=";
+    hash = "sha256-Da6OtNhw0vj+eVBAa4acv82fvJsUXM6AGLjQqjdYRrQ=";
   };
 
   build-system = with python3Packages; [
