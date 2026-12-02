From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.airthings-cloud: 0.3.1 -> 0.4.0
Date: Wed, 02 Dec 2026 08:34:55 +0000
Message-ID: <596484.patch.11455efad322@nixpkgs.nixlore.dev>
In-Reply-To: <596484@nixpkgs.nixlore.dev>
References: <596484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596484/commits/11455efad3224b9729fd5b3cf1b986ee2f79edb2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Danielhiversen/pyAirthings/compare/0.3.1...0.4.0

Changelog: https://github.com/Danielhiversen/pyAirthings/releases/tag/0.4.0
---
 pkgs/development/python-modules/airthings-cloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/airthings-cloud/default.nix b/pkgs/development/python-modules/airthings-cloud/default.nix
index 6e90a8cd636f..5d7d95aea137 100644
--- a/pkgs/development/python-modules/airthings-cloud/default.nix
+++ b/pkgs/development/python-modules/airthings-cloud/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "airthings-cloud";
-  version = "0.3.1";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pyAirthings";
     tag = finalAttrs.version;
-    hash = "sha256-HOhzMKYrKk3OvcfGc9/1Jrend/sjW0ZOmgNVr57jr7k=";
+    hash = "sha256-LVYzPAo84ZW1bdkKZ0Es6Rzb+yC1Ui6AIbkcdfuIMlo=";
   };
 
   build-system = [ setuptools ];
