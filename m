From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycparser: 3.00 -> 3.12
Date: Sun, 15 Nov 2026 14:51:12 +0000
Message-ID: <588618.patch.f5f10e618aa5@nixpkgs.nixlore.dev>
In-Reply-To: <588618@nixpkgs.nixlore.dev>
References: <588618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588618/commits/f5f10e618aa55aa290aca433c8e7be8a5c54f306
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eliben/pycparser/compare/release_v3.00...release_v3.12

Changelog: https://github.com/eliben/pycparser/releases/tag/release_v3.12
---
 pkgs/development/python-modules/pycparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycparser/default.nix b/pkgs/development/python-modules/pycparser/default.nix
index fa49f893a9df..b939470afa50 100644
--- a/pkgs/development/python-modules/pycparser/default.nix
+++ b/pkgs/development/python-modules/pycparser/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pycparser";
-  version = "3.00";
+  version = "3.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eliben";
     repo = "pycparser";
     tag = "release_v${finalAttrs.version}";
-    hash = "sha256-6eKc+p3xLyRPo3oCWP/dbMpHlkBXLy8XiGR0gTEHI2E=";
+    hash = "sha256-4FV6EYWFisA0nQaLDJVXLuPG5ttmP37lKACL+aWPtlM=";
   };
 
   build-system = [ setuptools ];
