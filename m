From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.fava-dashboards: 2.0.1 -> 2.0.2
Date: Sun, 09 Aug 2026 22:20:09 +0000
Message-ID: <550920.patch.edaf8f9f98bf@nixpkgs.nixlore.dev>
In-Reply-To: <550920@nixpkgs.nixlore.dev>
References: <550920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550920/commits/edaf8f9f98bfd779d7707912a2c2e93f5d52e075
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fava-dashboards/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fava-dashboards/default.nix b/pkgs/development/python-modules/fava-dashboards/default.nix
index b34f4f92e99e..1057f487bcb8 100644
--- a/pkgs/development/python-modules/fava-dashboards/default.nix
+++ b/pkgs/development/python-modules/fava-dashboards/default.nix
@@ -5,20 +5,21 @@
   stdenv,
   beanquery,
   fava,
+  flask,
   hatch-vcs,
   hatchling,
   pyyaml,
 }:
 buildPythonPackage rec {
   pname = "fava-dashboards";
-  version = "2.0.1";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andreasgerstmayr";
     repo = "fava-dashboards";
     tag = "v${version}";
-    hash = "sha256-48WS5ymgTN3843Rx3Va5/0ZoLsImrFat8BExOqvhL/c=";
+    hash = "sha256-1NJBV12/OIbJau2Z4RAp+QgV0jVlkznyDI/tWlfw2Bk=";
   };
 
   build-system = [
@@ -29,6 +30,7 @@ buildPythonPackage rec {
   dependencies = [
     beanquery
     fava
+    flask
     pyyaml
   ];
 
