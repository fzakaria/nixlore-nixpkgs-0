From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-aggregator: 4.1 -> 4.2
Date: Wed, 25 Nov 2026 09:39:43 +0000
Message-ID: <592959.patch.9935cb9c4174@nixpkgs.nixlore.dev>
In-Reply-To: <592959@nixpkgs.nixlore.dev>
References: <592959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592959/commits/9935cb9c4174ec2931bd8188af90cbaae9619c33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-aggregator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-aggregator/package.nix b/pkgs/by-name/gi/git-aggregator/package.nix
index f61bde4a0aea..75868ace5075 100644
--- a/pkgs/by-name/gi/git-aggregator/package.nix
+++ b/pkgs/by-name/gi/git-aggregator/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "git-aggregator";
-  version = "4.1";
+  version = "4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "acsone";
     repo = "git-aggregator";
     tag = finalAttrs.version;
-    hash = "sha256-sZYh3CN15WTCQ59W24ERJdP48EJt571cbkswLQ3JL2g=";
+    hash = "sha256-7JPf0y5g2ChqyAwy7UtJk3HKjk4x+uc6iIquYxGbQkQ=";
   };
 
   build-system = with python3Packages; [
