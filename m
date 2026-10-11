From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.uritools: 6.0.2 -> 6.1.3
Date: Sun, 11 Oct 2026 05:35:06 +0000
Message-ID: <572705.patch.a40cf46f6fc2@nixpkgs.nixlore.dev>
In-Reply-To: <572705@nixpkgs.nixlore.dev>
References: <572705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572705/commits/a40cf46f6fc2138f9b4c2165a98537ff7d86af50
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tkem/uritools/blob/v6.1.3/CHANGELOG.rst
---
 pkgs/development/python-modules/uritools/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/uritools/default.nix b/pkgs/development/python-modules/uritools/default.nix
index 4c6de860c585..14ccca540440 100644
--- a/pkgs/development/python-modules/uritools/default.nix
+++ b/pkgs/development/python-modules/uritools/default.nix
@@ -3,19 +3,23 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "uritools";
-  version = "6.0.2";
+  version = "6.1.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-TWccO4yiMKXUfvpfimk/PQFTHzj09SMXApm+c0zJhRs=";
+    hash = "sha256-OkmOfoXvMkk0PVcQYY1kGkFNoPuubSMFOtp5du6D6l8=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   pythonImportsCheck = [ "uritools" ];
 
