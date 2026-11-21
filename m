From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3Packages.flask-login: 0.6.3-unstable-2024-06-18 -> 0.6.3-unstable-2025-08-27
Date: Sat, 21 Nov 2026 22:08:38 +0000
Message-ID: <591501.patch.0ed6a34a81c5@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/0ed6a34a81c501cade065d336e59e3a88ee34ca7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/flask-login/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/flask-login/default.nix b/pkgs/development/python-modules/flask-login/default.nix
index 11ae76d4c8a4..8b5e4d739fc7 100644
--- a/pkgs/development/python-modules/flask-login/default.nix
+++ b/pkgs/development/python-modules/flask-login/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  flit-core,
+  flit-core_3,
 
   # dependencies
   flask,
@@ -19,17 +19,17 @@
 
 buildPythonPackage rec {
   pname = "flask-login";
-  version = "0.6.3-unstable-2024-06-18";
+  version = "0.6.3-unstable-2025-08-27";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "maxcountryman";
     repo = "flask-login";
-    rev = "30675c56b651389d47b47eeb1ad114decb35b8fc";
-    hash = "sha256-mIEYZnYWerjCetQuV2HRcmerMh2uLWNvHV7tfo5j4PU=";
+    rev = "c8bba84b9ba6768e878317fc46c54bd13fa1ac07";
+    hash = "sha256-kXpNJ1GKrymHF//0q0NMJZ3DdJ0MFKft3dOAyn9QD2A=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [ flit-core_3 ];
 
   dependencies = [
     flask
