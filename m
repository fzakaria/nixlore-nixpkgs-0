From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-asyncio: 1.4.1.post1 -> 1.5.0
Date: Thu, 19 Nov 2026 06:59:31 +0000
Message-ID: <590256.patch.0a63e425a6eb@nixpkgs.nixlore.dev>
In-Reply-To: <590256@nixpkgs.nixlore.dev>
References: <590256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590256/commits/0a63e425a6eb42d3cdc53beda01040e41035632c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytest-dev/pytest-asyncio/compare/v1.4.1.post1...v1.5.0

Changelog: https://github.com/pytest-dev/pytest-asyncio/blob/v1.5.0/docs/reference/changelog.rst
---
 pkgs/development/python-modules/pytest-asyncio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-asyncio/default.nix b/pkgs/development/python-modules/pytest-asyncio/default.nix
index d925d757ffb8..656aa131fcec 100644
--- a/pkgs/development/python-modules/pytest-asyncio/default.nix
+++ b/pkgs/development/python-modules/pytest-asyncio/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytest-asyncio";
-  version = "1.4.1.post1";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytest-dev";
     repo = "pytest-asyncio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4/fL+9JPhvOPB8Y5R/3vKOQhH48NiFhylg1c7NYBwcc=";
+    hash = "sha256-np9SwI2s6GWQjRCXbB6O7iOAOwYFwq7YqKDVU4n6abk=";
   };
 
   build-system = [ setuptools-scm ];
