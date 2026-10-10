From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.us: 3.2.0 -> 4.0.0
Date: Sat, 10 Oct 2026 15:30:06 +0000
Message-ID: <572523.patch.85a9d2bdc724@nixpkgs.nixlore.dev>
In-Reply-To: <572523@nixpkgs.nixlore.dev>
References: <572523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572523/commits/85a9d2bdc72426a916e5b0c8a68881ed0ded7cd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/us/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/us/default.nix b/pkgs/development/python-modules/us/default.nix
index 5f1f6f08fa8d..383c5e261f09 100644
--- a/pkgs/development/python-modules/us/default.nix
+++ b/pkgs/development/python-modules/us/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "us";
-  version = "3.2.0";
+  version = "4.0.0";
   pyproject = true;
 
   build-system = [ setuptools ];
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-yyI+hTk9zFFx6tDdISutxH+WZ7I3AP6j5+pfMQ1UUzg=";
+    hash = "sha256-fdTE5gPJQnty1+B75wDY9kO9zX9RlaErxjnxt+OOdJY=";
   };
 
   propagatedBuildInputs = [
