From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexploitdb: 0.3.48 -> 0.3.49
Date: Tue, 20 Oct 2026 01:00:09 +0000
Message-ID: <576180.patch.c896c88dd690@nixpkgs.nixlore.dev>
In-Reply-To: <576180@nixpkgs.nixlore.dev>
References: <576180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576180/commits/c896c88dd690dc5bf1eb95ec7940adef10b949b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyexploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexploitdb/default.nix b/pkgs/development/python-modules/pyexploitdb/default.nix
index fd15a6d1cfa8..c826b94fd9f5 100644
--- a/pkgs/development/python-modules/pyexploitdb/default.nix
+++ b/pkgs/development/python-modules/pyexploitdb/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyexploitdb";
-  version = "0.3.48";
+  version = "0.3.49";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-kfq8io7EQAcTm6Z5sVr7Y2MHxcDYWK7TWDtERaeP1GA=";
+    hash = "sha256-DiTMTuvYilbQaaPXlw1bTwWKh89GNWbecxcG/e1dgtk=";
   };
 
   build-system = [ setuptools ];
