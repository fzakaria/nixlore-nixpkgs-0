From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wyoming: 1.10.2 -> 1.11.0
Date: Wed, 04 Nov 2026 02:29:00 +0000
Message-ID: <582961.patch.c0ae3640aaf3@nixpkgs.nixlore.dev>
In-Reply-To: <582961@nixpkgs.nixlore.dev>
References: <582961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582961/commits/c0ae3640aaf3f6998fac9e89acaf01d5d4f74b33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wyoming/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wyoming/default.nix b/pkgs/development/python-modules/wyoming/default.nix
index 711982de9474..e977608c071e 100644
--- a/pkgs/development/python-modules/wyoming/default.nix
+++ b/pkgs/development/python-modules/wyoming/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "wyoming";
-  version = "1.10.2";
+  version = "1.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OHF-Voice";
     repo = "wyoming";
     tag = "v${version}";
-    hash = "sha256-8FrdmhjQKlZqTYiVA81WKNHK0vRxkEpPyMzwJU43KkA=";
+    hash = "sha256-O4uhRdhenSYtSWVR45YPUnctgrCevsApeyUmSRe/XFM=";
   };
 
   build-system = [ setuptools ];
