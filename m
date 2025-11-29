From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-backup: 0.51.3 -> 0.52.0
Date: Sat, 29 Nov 2025 22:53:53 +0000
Message-ID: <466408.patch.8d0726258c39@nixpkgs.nixlore.dev>
In-Reply-To: <466408@nixpkgs.nixlore.dev>
References: <466408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466408/commits/8d0726258c39e32bab8a32001b07451ce1743167
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/josegonzalez/python-github-backup/compare/0.51.3...0.52.0

Changelog: https://github.com/josegonzalez/python-github-backup/blob/0.52.0/CHANGES.rst
---
 pkgs/by-name/gi/github-backup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/github-backup/package.nix b/pkgs/by-name/gi/github-backup/package.nix
index 18898ccb21c6..b5c5feb7a03c 100644
--- a/pkgs/by-name/gi/github-backup/package.nix
+++ b/pkgs/by-name/gi/github-backup/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "github-backup";
-  version = "0.51.3";
+  version = "0.52.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "josegonzalez";
     repo = "python-github-backup";
     tag = version;
-    hash = "sha256-iaonBBOHu/12vzVhFnGznTKhMUy9JJc/+dTJhsSjvMo=";
+    hash = "sha256-rWHCmrLaPuIgvudygmjOgA+vuW5IBa47jVsPj5Cps0Y=";
   };
 
   build-system = with python3Packages; [
