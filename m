From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.probatio: 0.11.0 -> 0.11.1
Date: Wed, 19 Aug 2026 19:03:35 +0000
Message-ID: <554412.patch.f245cd71609b@nixpkgs.nixlore.dev>
In-Reply-To: <554412@nixpkgs.nixlore.dev>
References: <554412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554412/commits/f245cd71609b19debdb4319542014a4879f699ca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frenck/probatio/compare/v0.11.0...v0.11.1

Changelog: https://github.com/frenck/probatio/releases/tag/v0.11.1
---
 pkgs/development/python-modules/probatio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/probatio/default.nix b/pkgs/development/python-modules/probatio/default.nix
index e81ce3e63565..348c0fa4cbe3 100644
--- a/pkgs/development/python-modules/probatio/default.nix
+++ b/pkgs/development/python-modules/probatio/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "probatio";
-  version = "0.11.0";
+  version = "0.11.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "frenck";
     repo = "probatio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-II9E6t0SoIMgfRbuYyLSHmgjH19x0By185/kZaELEzI=";
+    hash = "sha256-vYo6q/Rvy31iBC4n+d1mYrhKpBP/03ojthzB1PdvBEs=";
   };
 
   build-system = [ hatchling ];
