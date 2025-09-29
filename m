From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dsl2html: 0.1.5 -> 0.2.0
Date: Mon, 29 Sep 2025 07:33:32 +0000
Message-ID: <447099.patch.095fc1042c75@nixpkgs.nixlore.dev>
In-Reply-To: <447099@nixpkgs.nixlore.dev>
References: <447099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447099/commits/095fc1042c75763aa6693917d32f29697ca735f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dsl2html/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dsl2html/default.nix b/pkgs/development/python-modules/dsl2html/default.nix
index 258f7a389a94..69af6cca431f 100644
--- a/pkgs/development/python-modules/dsl2html/default.nix
+++ b/pkgs/development/python-modules/dsl2html/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "dsl2html";
-  version = "0.1.5";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-LUtTMqQuwahIeMm9QvMe6rdHEw5LEjMQdyZFZvf/HRU=";
+    hash = "sha256-GIJgkUbnU3eRkBgkguAINgMH1YnDSs5I9gIdQWvmVc0=";
   };
 
   build-system = [ setuptools ];
