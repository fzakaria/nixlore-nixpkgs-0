From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ibm-watson: 11.1.0 -> 11.2.0
Date: Fri, 30 Jan 2026 04:39:21 +0000
Message-ID: <485227.patch.7a5332387083@nixpkgs.nixlore.dev>
In-Reply-To: <485227@nixpkgs.nixlore.dev>
References: <485227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485227/commits/7a5332387083011ecf176aa50a21200c8e564f3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ibm-watson/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ibm-watson/default.nix b/pkgs/development/python-modules/ibm-watson/default.nix
index 2221286d7f3c..4bbda2597a23 100644
--- a/pkgs/development/python-modules/ibm-watson/default.nix
+++ b/pkgs/development/python-modules/ibm-watson/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "ibm-watson";
-  version = "11.1.0";
+  version = "11.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "watson-developer-cloud";
     repo = "python-sdk";
     tag = "v${version}";
-    hash = "sha256-6xifendLRHekTOXDGEpyYxzucg9hRf85gwxS1FyBkCc=";
+    hash = "sha256-z+sGfYbPZcHQh6JGdVC2DDFHd0VIgC2GmvGvN+hrXU0=";
   };
 
   build-system = [ setuptools ];
