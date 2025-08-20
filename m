From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.add-trailing-comma: 3.1.0 -> 3.2.0
Date: Wed, 20 Aug 2025 20:41:07 +0000
Message-ID: <435387.patch.25e5386c5b10@nixpkgs.nixlore.dev>
In-Reply-To: <435387@nixpkgs.nixlore.dev>
References: <435387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435387/commits/25e5386c5b10df64841c45a7bc7619ee7b5c04a5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/asottile/add-trailing-comma/compare/v3.1.0...v3.2.0
---
 .../development/python-modules/add-trailing-comma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/add-trailing-comma/default.nix b/pkgs/development/python-modules/add-trailing-comma/default.nix
index 02bdedcaf798..ef046cd26cbf 100644
--- a/pkgs/development/python-modules/add-trailing-comma/default.nix
+++ b/pkgs/development/python-modules/add-trailing-comma/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "add-trailing-comma";
-  version = "3.1.0";
+  version = "3.2.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "asottile";
     repo = "add-trailing-comma";
     rev = "v${version}";
-    hash = "sha256-B+wjBy42RwabVz/6qEMGpB0JmwJ9hqSskwcNj4x/B/k=";
+    hash = "sha256-b9EHlx149NUAo9UHDZLE3BwSJY5WpxsUYi1mqz7rnHA=";
   };
 
   propagatedBuildInputs = [ tokenize-rt ];
