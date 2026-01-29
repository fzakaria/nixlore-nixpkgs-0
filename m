From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plaid-python: 38.0.0 -> 38.1.0
Date: Thu, 29 Jan 2026 02:17:25 +0000
Message-ID: <484942.patch.08c0a23b3ee5@nixpkgs.nixlore.dev>
In-Reply-To: <484942@nixpkgs.nixlore.dev>
References: <484942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484942/commits/08c0a23b3ee50e93993224a2f0660bd5472addb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plaid-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plaid-python/default.nix b/pkgs/development/python-modules/plaid-python/default.nix
index cac3470a5c31..8b5930ee9be0 100644
--- a/pkgs/development/python-modules/plaid-python/default.nix
+++ b/pkgs/development/python-modules/plaid-python/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "plaid-python";
-  version = "38.0.0";
+  version = "38.1.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "plaid_python";
     inherit version;
-    hash = "sha256-4BbYY8IQvQFs0MVjXflL2sa+pJjebcId14VVRd6nizI=";
+    hash = "sha256-j/AypUXwsaeL6iYjW7xo53wwE+YGMLv8TRwSZ8CeGFk=";
   };
 
   build-system = [ setuptools ];
