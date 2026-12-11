From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.laundrify-aio: 1.2.2 -> 1.2.3
Date: Fri, 11 Dec 2026 08:02:50 +0000
Message-ID: <600671.patch.9a93b37a50a3@nixpkgs.nixlore.dev>
In-Reply-To: <600671@nixpkgs.nixlore.dev>
References: <600671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600671/commits/9a93b37a50a388e40058fbcaf52ffda5edf66c3b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/laundrify/laundrify-pypi/compare/v1.2.2...v1.2.3
---
 pkgs/development/python-modules/laundrify-aio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/laundrify-aio/default.nix b/pkgs/development/python-modules/laundrify-aio/default.nix
index d4c4309c9a06..10cebe1cafcd 100644
--- a/pkgs/development/python-modules/laundrify-aio/default.nix
+++ b/pkgs/development/python-modules/laundrify-aio/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "laundrify-aio";
-  version = "1.2.2";
+  version = "1.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "laundrify";
     repo = "laundrify-pypi";
     tag = "v${version}";
-    hash = "sha256-iFQ0396BkGWM7Ma/I0gbXucd2/yPmEVF4IC3/bMK2SA=";
+    hash = "sha256-qGF8wcFomTI2dht6Cy77rojw+x9Tf63kzDS7XA+KTNs=";
   };
 
   build-system = [ setuptools ];
