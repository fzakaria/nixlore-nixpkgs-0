From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stac-validator: 4.6.1 -> 4.6.3
Date: Wed, 25 Nov 2026 13:21:31 +0000
Message-ID: <593064.patch.61a0012b428e@nixpkgs.nixlore.dev>
In-Reply-To: <593064@nixpkgs.nixlore.dev>
References: <593064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593064/commits/61a0012b428e534fa0f7ec4035dffb68579bc615
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stac-validator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stac-validator/default.nix b/pkgs/development/python-modules/stac-validator/default.nix
index e0f7231659ed..c71ff918c97d 100644
--- a/pkgs/development/python-modules/stac-validator/default.nix
+++ b/pkgs/development/python-modules/stac-validator/default.nix
@@ -15,14 +15,14 @@
 }:
 buildPythonPackage rec {
   pname = "stac-validator";
-  version = "4.6.1";
+  version = "4.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "StacLabs";
     repo = "stac-validator";
     tag = "v${version}";
-    hash = "sha256-H4vhinsfOY4kM2YRGJrl8+9Wj91gKo5aj8sTZV/LHX0=";
+    hash = "sha256-yYK95btAuf7s9/MJ7mLfyCNBm5IBuJRu/hUGK2wgGRo=";
   };
 
   build-system = [ setuptools ];
