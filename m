From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.sqlite-migrate: 0.1a2 -> 0.1b0
Date: Sun, 21 Sep 2025 13:14:54 +0000
Message-ID: <444958.patch.27754fc20072@nixpkgs.nixlore.dev>
In-Reply-To: <444958@nixpkgs.nixlore.dev>
References: <444958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444958/commits/27754fc2007206e3ed896839f53dfbe9e8c123e8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/simonw/sqlite-migrate/releases/tag/0.1b0
---
 pkgs/development/python-modules/sqlite-migrate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlite-migrate/default.nix b/pkgs/development/python-modules/sqlite-migrate/default.nix
index 8c1d58d9dc01..8d2d9855425f 100644
--- a/pkgs/development/python-modules/sqlite-migrate/default.nix
+++ b/pkgs/development/python-modules/sqlite-migrate/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "sqlite-migrate";
-  version = "0.1a2";
+  version = "0.1b0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wztAqe3TW0SQ4JX1XPWeA4KNJci5c3fNih97cmlPwRE=";
+    hash = "sha256-jVArPKS5xF5WASvTXAPSMjXwgjyXbUzpQMu0DjMIfe0=";
   };
 
   nativeBuildInputs = [ setuptools ];
