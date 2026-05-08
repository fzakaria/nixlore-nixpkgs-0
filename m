From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.countryinfo: 1.0.0 -> 1.0.1
Date: Fri, 08 May 2026 14:55:28 +0000
Message-ID: <518099.patch.d2b349c2a468@nixpkgs.nixlore.dev>
In-Reply-To: <518099@nixpkgs.nixlore.dev>
References: <518099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518099/commits/d2b349c2a4684d429b5195c37139bab0a3066c4f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/porimol/countryinfo/releases/tag/v1.0.1
---
 pkgs/development/python-modules/countryinfo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/countryinfo/default.nix b/pkgs/development/python-modules/countryinfo/default.nix
index 0db9aead3932..574e41ec04d7 100644
--- a/pkgs/development/python-modules/countryinfo/default.nix
+++ b/pkgs/development/python-modules/countryinfo/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage rec {
   pname = "countryinfo";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "porimol";
     repo = "countryinfo";
     tag = "v${version}";
-    hash = "sha256-Y4nJnjXg8raJx2f00DFMktdcWoLO09wqTFK6Fc8RKSI=";
+    hash = "sha256-PE9XiVH6XE+OSySL5Lo0MPWyIEX8xgeHQB7MttMfmz8=";
   };
 
   build-system = [ poetry-core ];
