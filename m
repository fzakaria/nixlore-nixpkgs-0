From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flake8-bugbear: 26.10.27 -> 26.11.9
Date: Wed, 11 Nov 2026 16:42:33 +0000
Message-ID: <586807.patch.7723cdcfb842@nixpkgs.nixlore.dev>
In-Reply-To: <586807@nixpkgs.nixlore.dev>
References: <586807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586807/commits/7723cdcfb8429f6f3d524b893f50520c80b9fabc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flake8-bugbear/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flake8-bugbear/default.nix b/pkgs/development/python-modules/flake8-bugbear/default.nix
index a8612bb286f5..9beae9f61508 100644
--- a/pkgs/development/python-modules/flake8-bugbear/default.nix
+++ b/pkgs/development/python-modules/flake8-bugbear/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "flake8-bugbear";
-  version = "26.10.27";
+  version = "26.11.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "flake8-bugbear";
     tag = version;
-    hash = "sha256-5TJtTikMmJPHx7h4euOYmu+DxM2TGpLwoyklrKndCGA=";
+    hash = "sha256-geiPStWS31/HlPfORjX9DKjhh9UecZlRON2+BZsuC4w=";
   };
 
   build-system = [ setuptools ];
