From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apycula: 0.35 -> 0.36
Date: Fri, 27 Nov 2026 03:19:18 +0000
Message-ID: <593952.patch.ca4889d3ccf6@nixpkgs.nixlore.dev>
In-Reply-To: <593952@nixpkgs.nixlore.dev>
References: <593952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593952/commits/ca4889d3ccf679a6bf9cd6e0a10346f14694c39a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apycula/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apycula/default.nix b/pkgs/development/python-modules/apycula/default.nix
index a5f1fc3b72b8..57e4d83401c0 100644
--- a/pkgs/development/python-modules/apycula/default.nix
+++ b/pkgs/development/python-modules/apycula/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "apycula";
-  version = "0.35";
+  version = "0.36";
   pyproject = true;
 
   # The Pypi archive contains necessary files generated with proprietary tools.
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-H9Fb3PUS647t2kjxHcgfw1I2p66QSxqIf9bqRBIPN8Y=";
+    hash = "sha256-GbDZ3GLQnLmvLm6fjNA02lpMLjtjKW2om5HuwI/Rqz8=";
   };
 
   build-system = [ setuptools-scm ];
