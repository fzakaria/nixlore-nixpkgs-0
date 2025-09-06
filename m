From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbf: 0.99.10 -> 0.99.11
Date: Sat, 06 Sep 2025 23:46:24 +0000
Message-ID: <440786.patch.c5b979806980@nixpkgs.nixlore.dev>
In-Reply-To: <440786@nixpkgs.nixlore.dev>
References: <440786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440786/commits/c5b979806980ec33a3407dbfd7d82265c45f9f4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbf/default.nix b/pkgs/development/python-modules/dbf/default.nix
index c4cd3561e851..ae7d6675ea74 100644
--- a/pkgs/development/python-modules/dbf/default.nix
+++ b/pkgs/development/python-modules/dbf/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "dbf";
-  version = "0.99.10";
+  version = "0.99.11";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-UAK7eleaUwLT22Nzjv4+nSUy6lSm9jAXbTUmQW/+AKI=";
+    hash = "sha256-IWnAUlLA776JfzRvBoMybsJYVL6rHQxkMN9ukDpXsxU=";
   };
 
   # Workaround for https://github.com/ethanfurman/dbf/issues/48
