From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setproctitle: 1.3.7 -> 1.3.8
Date: Fri, 16 Oct 2026 20:37:23 +0000
Message-ID: <574976.patch.fcf219f9cfa0@nixpkgs.nixlore.dev>
In-Reply-To: <574976@nixpkgs.nixlore.dev>
References: <574976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574976/commits/fcf219f9cfa00c74c1e3fe8338662019fb2aabde
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dvarrazzo/py-setproctitle/compare/version-1.3.7...version-1.3.8

Changelog: https://github.com/dvarrazzo/py-setproctitle/blob/version-1.3.8/HISTORY.rst
---
 pkgs/development/python-modules/setproctitle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setproctitle/default.nix b/pkgs/development/python-modules/setproctitle/default.nix
index 46daff35a257..59916d6f22d6 100644
--- a/pkgs/development/python-modules/setproctitle/default.nix
+++ b/pkgs/development/python-modules/setproctitle/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "setproctitle";
-  version = "1.3.7";
+  version = "1.3.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dvarrazzo";
     repo = "py-setproctitle";
     tag = "version-${version}";
-    hash = "sha256-dfOdtfOXRAoCQLW307+YMsFIWRv4CupbKUxckev1oUw=";
+    hash = "sha256-PGTaK9/Wwd5Lp2tZCVSrnPkfVwWvJIq8rWNQ83OH/eI=";
   };
 
   build-system = [ setuptools ];
