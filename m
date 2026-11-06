From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.asysocks: 0.2.18 -> 0.2.19
Date: Fri, 06 Nov 2026 09:36:05 +0000
Message-ID: <583943.patch.262649dd80a0@nixpkgs.nixlore.dev>
In-Reply-To: <583943@nixpkgs.nixlore.dev>
References: <583943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583943/commits/262649dd80a03cd02e6e07f80018eb899dc7c74b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/skelsec/asysocks/releases/tag/0.2.19
---
 pkgs/development/python-modules/asysocks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asysocks/default.nix b/pkgs/development/python-modules/asysocks/default.nix
index a735a23082d1..b4638944f675 100644
--- a/pkgs/development/python-modules/asysocks/default.nix
+++ b/pkgs/development/python-modules/asysocks/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "asysocks";
-  version = "0.2.18";
+  version = "0.2.19";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-zGGW6CyK3Is84jId3fY1UAx2AxbaS3zKMhtTLLs9/fU=";
+    hash = "sha256-yP+hVK18pGqqBsH4bzR7wg87jGlhhrCPxBk3kSErK+w=";
   };
 
   build-system = [ setuptools ];
