From: "Dhananjay Balan" <mail@dbalan.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgcli: 4.6.0 -> 4.7.1
Date: Sat, 26 Sep 2026 21:40:47 +0000
Message-ID: <567251.patch.32f949cbb923@nixpkgs.nixlore.dev>
In-Reply-To: <567251@nixpkgs.nixlore.dev>
References: <567251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567251/commits/32f949cbb923cfbca041180f0cd44390530882e9
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pgcli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pgcli/default.nix b/pkgs/development/python-modules/pgcli/default.nix
index f2f962c828a0..bc2da2cafed5 100644
--- a/pkgs/development/python-modules/pgcli/default.nix
+++ b/pkgs/development/python-modules/pgcli/default.nix
@@ -26,12 +26,12 @@
 # integrating with ipython-sql
 buildPythonPackage rec {
   pname = "pgcli";
-  version = "4.6.0";
+  version = "4.7.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-SwYzps51PqOPsf4txUtmtzLE0LKfrfSMrXiy5/ZjbZ0=";
+    hash = "sha256-GV0ArplMidQ+2OVw3foKn7YQXmt4Pfwets6psybcM0Y=";
   };
 
   pythonRelaxDeps = [ "click" ];
