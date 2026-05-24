From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.leidenalg: 0.11.0 -> 0.12.0
Date: Sun, 24 May 2026 20:01:44 +0000
Message-ID: <523746.patch.64f2ef6bd045@nixpkgs.nixlore.dev>
In-Reply-To: <523746@nixpkgs.nixlore.dev>
References: <523746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523746/commits/64f2ef6bd0458cd03fe24670987124299695135e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vtraag/leidenalg/compare/0.11.0...0.12.0

Changelog: https://github.com/vtraag/leidenalg/blob/0.12.0/CHANGELOG
---
 pkgs/development/python-modules/leidenalg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/leidenalg/default.nix b/pkgs/development/python-modules/leidenalg/default.nix
index 85f25ad082f2..1d8063d8fed5 100644
--- a/pkgs/development/python-modules/leidenalg/default.nix
+++ b/pkgs/development/python-modules/leidenalg/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "leidenalg";
-  version = "0.11.0";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vtraag";
     repo = "leidenalg";
     tag = version;
-    hash = "sha256-u4xW1gsWDpbsFVLlOIiPZtpw9t4iFBC7fzwn04flev8=";
+    hash = "sha256-E8mFzEVzff3BEt5sPDXy8/ofZgVfzgiUyIqT59/Trd0=";
   };
 
   build-system = [ setuptools-scm ];
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     libleidenalg
   ];
 
-  propagatedBuildInputs = [ igraph ];
+  dependencies = [ igraph ];
 
   nativeCheckInputs = [
     ddt
