From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numdifftools: 0.11.0 -> 0.11.1
Date: Fri, 11 Sep 2026 11:58:15 +0000
Message-ID: <562263.patch.8e5675cc8ebd@nixpkgs.nixlore.dev>
In-Reply-To: <562263@nixpkgs.nixlore.dev>
References: <562263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562263/commits/8e5675cc8ebd408311a940f537a03db9f36f3d54
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pbrod/numdifftools/compare/v0.11.0...v0.11.1

Changelog: https://github.com/pbrod/numdifftools/blob/v0.11.1/CHANGELOG.md
---
 pkgs/development/python-modules/numdifftools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numdifftools/default.nix b/pkgs/development/python-modules/numdifftools/default.nix
index c5122c59983e..263249c8555b 100644
--- a/pkgs/development/python-modules/numdifftools/default.nix
+++ b/pkgs/development/python-modules/numdifftools/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "numdifftools";
-  version = "0.11.0";
+  version = "0.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pbrod";
     repo = "numdifftools";
     tag = "v${version}";
-    hash = "sha256-3Bmh6quHc2Kr+1vNqZrmYgnCOGqvPplabPcZQkilLnI=";
+    hash = "sha256-NgMqnIMRGdm33v+iH++tFL9a7MczyLGVBKiL6eAC5xw=";
   };
 
   build-system = [ pdm-backend ];
