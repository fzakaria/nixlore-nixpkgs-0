From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ppdeep: 20260218 -> 20260221
Date: Thu, 26 Feb 2026 19:51:33 +0000
Message-ID: <494467.patch.b825a7b76314@nixpkgs.nixlore.dev>
In-Reply-To: <494467@nixpkgs.nixlore.dev>
References: <494467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494467/commits/b825a7b763142b2fed8a34b0fbc510082756e615
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ppdeep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ppdeep/default.nix b/pkgs/development/python-modules/ppdeep/default.nix
index c93a619a9a9a..f7bfb8ebce90 100644
--- a/pkgs/development/python-modules/ppdeep/default.nix
+++ b/pkgs/development/python-modules/ppdeep/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ppdeep";
-  version = "20260218";
+  version = "20260221";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Jp9jwVhfWA6AFsMef3N/FDot34RA5bDK88oZLONTKis=";
+    hash = "sha256-i+H0Fkt60vfEClGmZNMXZwHkCy+cG5bRju/68G3+/5Q=";
   };
 
   build-system = [ setuptools ];
