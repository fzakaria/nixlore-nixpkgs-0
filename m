From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pysilero-vad: 3.0.1 -> 3.2.0
Date: Mon, 12 Jan 2026 16:09:58 +0000
Message-ID: <479405.patch.839cf5843539@nixpkgs.nixlore.dev>
In-Reply-To: <479405@nixpkgs.nixlore.dev>
References: <479405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479405/commits/839cf584353995545747e4534685357b695c157f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rhasspy/pysilero-vad/compare/v3.0.1...v3.2.0

Changelog: https://github.com/rhasspy/pysilero-vad/blob/v3.2.0/CHANGELOG.md
---
 pkgs/development/python-modules/pysilero-vad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysilero-vad/default.nix b/pkgs/development/python-modules/pysilero-vad/default.nix
index c7f2296bf646..b0632806c3e4 100644
--- a/pkgs/development/python-modules/pysilero-vad/default.nix
+++ b/pkgs/development/python-modules/pysilero-vad/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pysilero-vad";
-  version = "3.0.1";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "pysilero-vad";
     tag = "v${version}";
-    hash = "sha256-DZjinW4jXsygJSUq3iNt82mbnVj7DN8hUxUDe1NkpHM=";
+    hash = "sha256-cqjuU5JtsL+Fp3m3uzz8flrJEyn+JDUMWsXU0Ioh87U=";
   };
 
   build-system = [ setuptools ];
