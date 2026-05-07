From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alphaessopenapi: 0.0.17 -> 0.016
Date: Thu, 07 May 2026 14:03:24 +0000
Message-ID: <517694.patch.8a5ae8e3d6fb@nixpkgs.nixlore.dev>
In-Reply-To: <517694@nixpkgs.nixlore.dev>
References: <517694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517694/commits/8a5ae8e3d6fbd3bc73281d7ee70375b8afafa132
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/alphaessopenapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alphaessopenapi/default.nix b/pkgs/development/python-modules/alphaessopenapi/default.nix
index f0a28f9c2fce..e9b0e169080b 100644
--- a/pkgs/development/python-modules/alphaessopenapi/default.nix
+++ b/pkgs/development/python-modules/alphaessopenapi/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage rec {
   pname = "alphaess";
-  version = "0.0.17";
+  version = "0.016";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CharlesGillanders";
     repo = "alphaess-openAPI";
     tag = version;
-    sha256 = "sha256-ECOL1fCJDL9OEDKElw9yAzF5SF3RB/6TrgK26ddtSzw=";
+    sha256 = "sha256-kmKC3NWxu4Auphsc2RFkHVbJVFGrEpT7SeLk4bHl8N0=";
   };
 
   build-system = [ setuptools ];
