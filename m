From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiostream: 0.7.2 -> 0.8.1
Date: Fri, 30 Oct 2026 11:35:04 +0000
Message-ID: <580943.patch.1f12647755ae@nixpkgs.nixlore.dev>
In-Reply-To: <580943@nixpkgs.nixlore.dev>
References: <580943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580943/commits/1f12647755aed42a0a05bd58a14ed44866ecb658
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vxgmichel/aiostream/compare/v0.7.2...v0.8.1

Changelog: https://github.com/vxgmichel/aiostream/releases/tag/v0.8.1
---
 pkgs/development/python-modules/aiostream/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiostream/default.nix b/pkgs/development/python-modules/aiostream/default.nix
index e8887a087515..83127cdd77b2 100644
--- a/pkgs/development/python-modules/aiostream/default.nix
+++ b/pkgs/development/python-modules/aiostream/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "aiostream";
-  version = "0.7.2";
+  version = "0.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vxgmichel";
     repo = "aiostream";
     tag = "v${version}";
-    hash = "sha256-YUIDB4FLcXjSGWqpiM2tn2l0DpSwAnlYvalIgIB7T44=";
+    hash = "sha256-eO1vcLH+WICMDzm6tSEOxQXNS3KBIW1x0M/0fKkrRUE=";
   };
 
   build-system = [ setuptools ];
