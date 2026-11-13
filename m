From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.josepy: 2.2.0 -> 2.3.0
Date: Fri, 13 Nov 2026 22:58:47 +0000
Message-ID: <587880.patch.ead46275771d@nixpkgs.nixlore.dev>
In-Reply-To: <587880@nixpkgs.nixlore.dev>
References: <587880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587880/commits/ead46275771d38711fc3dff0671da65e4d410131
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/certbot/josepy/compare/v2.2.0...v2.3.0

Changelog: https://github.com/certbot/josepy/blob/v2.3.0/CHANGELOG.rst
---
 pkgs/development/python-modules/josepy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/josepy/default.nix b/pkgs/development/python-modules/josepy/default.nix
index 8f477931a349..17ae245b5689 100644
--- a/pkgs/development/python-modules/josepy/default.nix
+++ b/pkgs/development/python-modules/josepy/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "josepy";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "certbot";
     repo = "josepy";
     tag = "v${version}";
-    hash = "sha256-3YzcXdzwf5elkEJeCn4wBb987HTrYM5tT2XfOQIpZ9Q=";
+    hash = "sha256-7pyJ7DP4mB94MuuoJQ1Leb2LQINiqFSISIVwfPWZ9OA=";
   };
 
   build-system = [ poetry-core ];
