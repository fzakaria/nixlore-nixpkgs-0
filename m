From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261130 -> 1.1.2.20261201
Date: Wed, 02 Dec 2026 08:48:08 +0000
Message-ID: <596502.patch.149f882f6bdf@nixpkgs.nixlore.dev>
In-Reply-To: <596502@nixpkgs.nixlore.dev>
References: <596502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596502/commits/149f882f6bdf9f203d5e896fc4ab6fc2ab911a89
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261201-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 7c0e272451a4..9c26e4a67344 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261130";
+  version = "1.1.2.20261201";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-PY1BUKfb7mk9lW0PawiyjRtCIeJB5h7TB7hFeVNbNPk=";
+    hash = "sha256-elRrysc3hSrYZK7uL7MUL2CPmzkdQ0yeVjwWuCdQVOs=";
   };
 
   postPatch = ''
