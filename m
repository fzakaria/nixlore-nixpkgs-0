From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynetio: 0.1.8 -> 0.1.9.1
Date: Wed, 13 Aug 2025 12:45:12 +0000
Message-ID: <433382.patch.9da9be5e524d@nixpkgs.nixlore.dev>
In-Reply-To: <433382@nixpkgs.nixlore.dev>
References: <433382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433382/commits/9da9be5e524dcbd0d06042c0ab3563dba6105872
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynetio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynetio/default.nix b/pkgs/development/python-modules/pynetio/default.nix
index c2c7652c6856..230397e80910 100644
--- a/pkgs/development/python-modules/pynetio/default.nix
+++ b/pkgs/development/python-modules/pynetio/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "pynetio";
-  version = "0.1.8";
+  version = "0.1.9.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-SSe6OHubWszOTnwytL/3GhzD4lGIz9kxS75kuJv7vKA=";
+    hash = "sha256-Z6pLZPcQrPy3z/wCwCO2S4FvkJYKDZ6dy/IlwImPeb8=";
   };
 
   build-system = [ setuptools ];
