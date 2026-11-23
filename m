From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.asyauth: 0.0.25 -> 0.0.26
Date: Mon, 23 Nov 2026 10:41:14 +0000
Message-ID: <592065.patch.2d3a33eb94bb@nixpkgs.nixlore.dev>
In-Reply-To: <592065@nixpkgs.nixlore.dev>
References: <592065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592065/commits/2d3a33eb94bbbcbe857aa19e55e27f46d7fb9d3c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/skelsec/asyauth/releases/tag/0.0.26
---
 pkgs/development/python-modules/asyauth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyauth/default.nix b/pkgs/development/python-modules/asyauth/default.nix
index 879e9c687ec9..5d749b2b0756 100644
--- a/pkgs/development/python-modules/asyauth/default.nix
+++ b/pkgs/development/python-modules/asyauth/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "asyauth";
-  version = "0.0.25";
+  version = "0.0.26";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-YyZZnnlRvfn9Hf7iCBHbvvQfX91ZHbzLjYr21O3DZ3U=";
+    hash = "sha256-TA3yfpuhppzVnjdVEYFpi6d/UD5OzZlmsKUI9MRy9NI=";
   };
 
   build-system = [ setuptools ];
