From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hepdata-lib: 0.21.0 -> 0.21.1
Date: Thu, 26 Nov 2026 14:24:42 +0000
Message-ID: <593654.patch.6d39bc72d5cd@nixpkgs.nixlore.dev>
In-Reply-To: <593654@nixpkgs.nixlore.dev>
References: <593654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593654/commits/6d39bc72d5cd31886d04ca6ee0d4db84ccf0f71c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hepdata-lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hepdata-lib/default.nix b/pkgs/development/python-modules/hepdata-lib/default.nix
index a0edc79f27ae..c77e06c852d0 100644
--- a/pkgs/development/python-modules/hepdata-lib/default.nix
+++ b/pkgs/development/python-modules/hepdata-lib/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hepdata_lib";
-  version = "0.21.0";
+  version = "0.21.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "HEPData";
     repo = "hepdata_lib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+RoiH0yFfR2dJxstk4JWUHWNk5TQH6fgEl7f78Ej2KI=";
+    hash = "sha256-mGBvcNHeTJ68CH9xqI8x+3gquzJmkDQK2z2vrqgltTY=";
   };
 
   build-system = [ setuptools ];
