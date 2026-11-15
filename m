From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lhpapi: 1.0.11 -> 1.0.13 release note: https://github.com/stephan192/lhpapi/releases/tag/v1.0.13 changelog: https://github.com/stephan192/lhpapi/compare/v1.0.11...v1.0.13
Date: Sun, 15 Nov 2026 19:40:11 +0000
Message-ID: <588716.patch.8b5fbedcb2d9@nixpkgs.nixlore.dev>
In-Reply-To: <588716@nixpkgs.nixlore.dev>
References: <588716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588716/commits/8b5fbedcb2d9eb36b38515110594d97acd795fc6
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lhpapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lhpapi/default.nix b/pkgs/development/python-modules/lhpapi/default.nix
index c3c15ed85f5d..5adfbfeb8ec3 100644
--- a/pkgs/development/python-modules/lhpapi/default.nix
+++ b/pkgs/development/python-modules/lhpapi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "lhpapi";
-  version = "1.0.11";
+  version = "1.0.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stephan192";
     repo = "lhpapi";
     tag = "v${version}";
-    hash = "sha256-tz1/+NTg8wI0mWcPfM1zk7EheUwShv8eCoYA7wAb/lM=";
+    hash = "sha256-a+ehnnBtIQcd9etIQvrLOz2o0wUrNUZkGBoI5nUHKxk=";
   };
 
   dependencies = [
