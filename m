From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-caching: 2.5.0 -> 2.5.1
Date: Thu, 29 Oct 2026 05:26:46 +0000
Message-ID: <580388.patch.a8967d0fb698@nixpkgs.nixlore.dev>
In-Reply-To: <580388@nixpkgs.nixlore.dev>
References: <580388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580388/commits/a8967d0fb6984ba256be5230a00688669afaf5e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-caching/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-caching/default.nix b/pkgs/development/python-modules/flask-caching/default.nix
index c0d1d723be4a..304b5665f6c5 100644
--- a/pkgs/development/python-modules/flask-caching/default.nix
+++ b/pkgs/development/python-modules/flask-caching/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "flask-caching";
-  version = "2.5.0";
+  version = "2.5.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "flask_caching";
     inherit version;
-    hash = "sha256-Wod5tUaV+W4bSnoUndjG2GNDPqZjJ83kMRzn/XtXOR8=";
+    hash = "sha256-91tFH94/qsDieNpyJjgYE03sqMS6a7B7mzsjiZE2ja4=";
   };
 
   build-system = [ flit-core ];
