From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.minikerberos: 0.4.12 -> 0.4.13
Date: Mon, 23 Nov 2026 10:41:13 +0000
Message-ID: <592065.patch.bf6ea9f72547@nixpkgs.nixlore.dev>
In-Reply-To: <592065@nixpkgs.nixlore.dev>
References: <592065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592065/commits/bf6ea9f7254788987cd8ac1e5628369b9ac83998
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/skelsec/minikerberos/releases/tag/0.4.13
---
 pkgs/development/python-modules/minikerberos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/minikerberos/default.nix b/pkgs/development/python-modules/minikerberos/default.nix
index 700e3c7245f0..f4d04170c961 100644
--- a/pkgs/development/python-modules/minikerberos/default.nix
+++ b/pkgs/development/python-modules/minikerberos/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "minikerberos";
-  version = "0.4.12";
+  version = "0.4.13";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-YHSY1DAELWulPzkKWhHgopyx03RLuxMO8ue/L16GsGw=";
+    hash = "sha256-BbmmuKeqrYw2Vdz/TZ9zHqLvH67uJ5xaOXhxg6Dz6X8=";
   };
 
   build-system = [ setuptools ];
