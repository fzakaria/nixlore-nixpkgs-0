From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261206 -> 1.1.2.20261207
Date: Tue, 08 Dec 2026 07:51:04 +0000
Message-ID: <599105.patch.075694479396@nixpkgs.nixlore.dev>
In-Reply-To: <599105@nixpkgs.nixlore.dev>
References: <599105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599105/commits/07569447939660c2b67ef21040279a5247bb6028
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261207-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index d2e07cf57653..2e42b7ad75e6 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261206";
+  version = "1.1.2.20261207";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-HnvgXpJ3KadIafwxjGHRFkfyXEl8skFZ0CB0XE/q390=";
+    hash = "sha256-ul9hwIDBkGqnCgjH+C/uxzIlX4sOgISeKFzbXFM2Nyc=";
   };
 
   postPatch = ''
