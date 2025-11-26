From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.taskw: propagate distutils
Date: Wed, 26 Nov 2025 02:49:51 +0000
Message-ID: <465130.patch.69177f3ad552@nixpkgs.nixlore.dev>
In-Reply-To: <465130@nixpkgs.nixlore.dev>
References: <465130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465130/commits/69177f3ad5528f4e6bbbd02c697dacda8bdc8075
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
