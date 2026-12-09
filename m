From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.publicsuffixlist: 1.1.2.20261207 -> 1.1.2.20261208
Date: Wed, 09 Dec 2026 07:33:18 +0000
Message-ID: <599720.patch.11385c2b6fff@nixpkgs.nixlore.dev>
In-Reply-To: <599720@nixpkgs.nixlore.dev>
References: <599720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599720/commits/11385c2b6fff586ac3a3a03bfdf8cbef987e44f0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261208-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 2e42b7ad75e6..6aebdd346117 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261207";
+  version = "1.1.2.20261208";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-ul9hwIDBkGqnCgjH+C/uxzIlX4sOgISeKFzbXFM2Nyc=";
+    hash = "sha256-0KO1j9MEwyqwXSdB/6KygvJ4xkb+BMp3q3JDXbSZo6g=";
   };
 
   postPatch = ''
