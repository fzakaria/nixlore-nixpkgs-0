From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dirigera: 1.4.1 -> 1.6.0
Date: Fri, 30 Oct 2026 11:14:20 +0000
Message-ID: <580932.patch.2c422f401d35@nixpkgs.nixlore.dev>
In-Reply-To: <580932@nixpkgs.nixlore.dev>
References: <580932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580932/commits/2c422f401d3537109c4e5a01cea10131a0a576c3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Leggin/dirigera/compare/v1.4.1...v1.6.0

Changelog: https://github.com/Leggin/dirigera/releases/tag/v1.6.0
---
 pkgs/development/python-modules/dirigera/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dirigera/default.nix b/pkgs/development/python-modules/dirigera/default.nix
index a64894580a9a..824fc816d8b7 100644
--- a/pkgs/development/python-modules/dirigera/default.nix
+++ b/pkgs/development/python-modules/dirigera/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dirigera";
-  version = "1.4.1";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Leggin";
     repo = "dirigera";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-feCdIXw1mm8lhvv4tQ4zM9wLBWSzeBa6pHxPPmDbN8s=";
+    hash = "sha256-NiQNFW61YCUiFDQxaA3Kdi23039JrEgNyvUa8AoSZJc=";
   };
 
   build-system = [ setuptools ];
