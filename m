From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hpapi: 1.0.13 -> 1.0.14
Date: Sat, 21 Nov 2026 10:12:29 +0000
Message-ID: <591230.patch.88da263d0699@nixpkgs.nixlore.dev>
In-Reply-To: <591230@nixpkgs.nixlore.dev>
References: <591230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591230/commits/88da263d06991809ba58339ed9c557fdd0eb5cf3
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/stephan192/lhpapi/releases/tag/v1.0.14
---
 pkgs/development/python-modules/lhpapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lhpapi/default.nix b/pkgs/development/python-modules/lhpapi/default.nix
index 5adfbfeb8ec3..eec2551e32df 100644
--- a/pkgs/development/python-modules/lhpapi/default.nix
+++ b/pkgs/development/python-modules/lhpapi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "lhpapi";
-  version = "1.0.13";
+  version = "1.0.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stephan192";
     repo = "lhpapi";
     tag = "v${version}";
-    hash = "sha256-a+ehnnBtIQcd9etIQvrLOz2o0wUrNUZkGBoI5nUHKxk=";
+    hash = "sha256-VNYTUnczB9oQncLoXtLSlLeu4tHtmum7XGVukG4zMcs=";
   };
 
   dependencies = [
