From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyowm: drop setuptools from dependencies (revert #305275)
Date: Sat, 10 Oct 2026 18:19:41 +0000
Message-ID: <572570.patch.e473b65eb3de@nixpkgs.nixlore.dev>
In-Reply-To: <572570@nixpkgs.nixlore.dev>
References: <572570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572570/commits/e473b65eb3de5d7377803da66293430e5b6a0ea7
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was dropped in csparpa/pyowm#435 due to the API deprecation
---
 pkgs/development/python-modules/pyowm/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyowm/default.nix b/pkgs/development/python-modules/pyowm/default.nix
index 3f0ca9fbd483..ae95c320ff52 100644
--- a/pkgs/development/python-modules/pyowm/default.nix
+++ b/pkgs/development/python-modules/pyowm/default.nix
@@ -29,7 +29,6 @@ buildPythonPackage rec {
     geojson
     pysocks
     requests
-    setuptools
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
