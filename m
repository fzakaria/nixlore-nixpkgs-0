From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.okta: 3.4.4 -> 3.4.6
Date: Sun, 22 Mar 2026 14:40:00 +0000
Message-ID: <502226.patch.5abc01660c6d@nixpkgs.nixlore.dev>
In-Reply-To: <502226@nixpkgs.nixlore.dev>
References: <502226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502226/commits/5abc01660c6d12aaf08e6f1a5a00af4abb7a8271
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/okta/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/okta/default.nix b/pkgs/development/python-modules/okta/default.nix
index dc4fd1d96a4f..0c59f7f9c343 100644
--- a/pkgs/development/python-modules/okta/default.nix
+++ b/pkgs/development/python-modules/okta/default.nix
@@ -26,12 +26,12 @@
 
 buildPythonPackage rec {
   pname = "okta";
-  version = "3.4.4";
+  version = "3.4.6";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-58ghdrWv0jAeO2heBxViDf2SUT/EWZkUfjPXSFJjo/I=";
+    hash = "sha256-BoqROQybn5mYqE7i1CzVwINSyjosRHaC6mBP9AUMzfc=";
   };
 
   build-system = [ setuptools ];
