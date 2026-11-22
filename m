From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-sbom: 0.3.1 -> 0.5.0
Date: Sun, 22 Nov 2026 14:04:42 +0000
Message-ID: <591741.patch.c3195a482fd5@nixpkgs.nixlore.dev>
In-Reply-To: <591741@nixpkgs.nixlore.dev>
References: <591741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591741/commits/c3195a482fd5d441d01ec821711982b8ce740b37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-sbom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-sbom/default.nix b/pkgs/development/python-modules/python-sbom/default.nix
index 96b1a560d3fe..7cbbd9ccd3a0 100644
--- a/pkgs/development/python-modules/python-sbom/default.nix
+++ b/pkgs/development/python-modules/python-sbom/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-sbom";
-  version = "0.3.1";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "python-sbom";
     tag = finalAttrs.version;
-    hash = "sha256-3PISPLGVcaJmCuUh/kxZTqS3kmYqWmYFqS+96LhxhJA=";
+    hash = "sha256-+Hm571vb/5aiSO6DGw/veL8ipW20m3oBTflETaL3vik=";
   };
 
   postPatch = ''
