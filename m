From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.aiorpcx: 0.24.0 -> 0.25.0
Date: Fri, 18 Jul 2025 10:37:23 +0000
Message-ID: <426336.patch.6e4d8ab1ce17@nixpkgs.nixlore.dev>
In-Reply-To: <426336@nixpkgs.nixlore.dev>
References: <426336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426336/commits/6e4d8ab1ce1756a559fd7e1636cfe66aad3cccaf
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiorpcx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiorpcx/default.nix b/pkgs/development/python-modules/aiorpcx/default.nix
index e17bb9db840d..db3f3f209416 100644
--- a/pkgs/development/python-modules/aiorpcx/default.nix
+++ b/pkgs/development/python-modules/aiorpcx/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "aiorpcx";
-  version = "0.24.0";
+  version = "0.25.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kyuupichan";
     repo = "aiorpcX";
-    tag = "0.24"; # TODO: https://github.com/kyuupichan/aiorpcX/issues/52
-    hash = "sha256-0c4AqKDWAmAFR1t42VE54kgbupe4ljajCR/TB5fZfME=";
+    tag = version;
+    hash = "sha256-mFg9mWrlnfXiQpgZ1rxvUy9TBfwy41XEKmsCf2nvxGo=";
   };
 
   build-system = [ setuptools ];
