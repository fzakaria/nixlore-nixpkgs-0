From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-aosmith: 1.0.17 -> 1.0.18
Date: Fri, 22 May 2026 19:21:12 +0000
Message-ID: <523126.patch.65a978ffb95b@nixpkgs.nixlore.dev>
In-Reply-To: <523126@nixpkgs.nixlore.dev>
References: <523126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523126/commits/65a978ffb95bc39f87438cd11dae13f0e8b6638b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdr99/py-aosmith/compare/1.0.17...1.0.18
---
 pkgs/development/python-modules/py-aosmith/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/py-aosmith/default.nix b/pkgs/development/python-modules/py-aosmith/default.nix
index 58e72275d643..ad6bd00223ae 100644
--- a/pkgs/development/python-modules/py-aosmith/default.nix
+++ b/pkgs/development/python-modules/py-aosmith/default.nix
@@ -9,20 +9,18 @@
 
 buildPythonPackage rec {
   pname = "py-aosmith";
-  version = "1.0.17";
+  version = "1.0.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bdr99";
     repo = "py-aosmith";
     tag = version;
-    hash = "sha256-qBnHe4w59QW18osEf+9Y46eEx/W/GzARkwJlJ+9wPr0=";
+    hash = "sha256-sR7yUl97MlxdJHLrA8IjODNk7LJhVxqraaUkPljuMZg=";
   };
 
   build-system = [ poetry-core ];
 
-  pythonRelaxDeps = [ "tenacity" ];
-
   dependencies = [
     aiohttp
     tenacity
