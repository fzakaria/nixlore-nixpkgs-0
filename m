From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.waterfurnace: 1.9.0 -> 1.9.7
Date: Fri, 18 Sep 2026 18:04:59 +0000
Message-ID: <564670.patch.32a66dc828cd@nixpkgs.nixlore.dev>
In-Reply-To: <564670@nixpkgs.nixlore.dev>
References: <564670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564670/commits/32a66dc828cde8d4e982e83b98d6bdf049ebc438
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sdague/waterfurnace/compare/v1.9.0...v1.9.7

Changelog: https://github.com/sdague/waterfurnace/blob/v1.9.7/HISTORY.rst
---
 pkgs/development/python-modules/waterfurnace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/waterfurnace/default.nix b/pkgs/development/python-modules/waterfurnace/default.nix
index cdeb115b1f10..51db12bc0d65 100644
--- a/pkgs/development/python-modules/waterfurnace/default.nix
+++ b/pkgs/development/python-modules/waterfurnace/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "waterfurnace";
-  version = "1.9.0";
+  version = "1.9.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sdague";
     repo = "waterfurnace";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PvcewNEs+EKygUGGXsjOD/RuZvLYkO2zuOM99Z0yI48=";
+    hash = "sha256-YiLdjK0c1+cx+gHy3nHZcr66q1dXoln1KSXTXvugRTI=";
   };
 
   build-system = [ setuptools ];
