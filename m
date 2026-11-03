From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.koji: 1.36.0 -> 1.36.1
Date: Tue, 03 Nov 2026 01:02:49 +0000
Message-ID: <582497.patch.44a6e857f5a1@nixpkgs.nixlore.dev>
In-Reply-To: <582497@nixpkgs.nixlore.dev>
References: <582497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582497/commits/44a6e857f5a14a480a6ab5394b3fb698fd693b4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/koji/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/koji/default.nix b/pkgs/development/python-modules/koji/default.nix
index e86b4b5384f0..d0827e8e893f 100644
--- a/pkgs/development/python-modules/koji/default.nix
+++ b/pkgs/development/python-modules/koji/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "koji";
-  version = "1.36.0";
+  version = "1.36.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-SBVSueyarVXjk8bF+S6DS8Iojh2gHqZ+5IymNGbEBJ4=";
+    hash = "sha256-j6KnXseGwQB83MLFWJVtxkY7axzI9oIBonsUUVZYZEQ=";
   };
 
   build-system = [ setuptools ];
