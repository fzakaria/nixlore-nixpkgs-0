From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.taskw: propagate distutils
Date: Fri, 12 Dec 2025 03:42:02 +0000
Message-ID: <470049.patch.05ee199ff994@nixpkgs.nixlore.dev>
In-Reply-To: <470049@nixpkgs.nixlore.dev>
References: <470049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470049/commits/05ee199ff9941b526ed8b25b88d7865cc81ee053
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 69177f3ad5528f4e6bbbd02c697dacda8bdc8075)
---
 pkgs/development/python-modules/taskw/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/taskw/default.nix b/pkgs/development/python-modules/taskw/default.nix
index 56d9f27415fb..e0f6c58b6b61 100644
--- a/pkgs/development/python-modules/taskw/default.nix
+++ b/pkgs/development/python-modules/taskw/default.nix
@@ -43,10 +43,10 @@ buildPythonPackage rec {
 
   buildInputs = [
     taskwarrior2
-    distutils
   ];
 
   dependencies = [
+    distutils
     kitchen
     python-dateutil
     pytz
