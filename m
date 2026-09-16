From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.convertdate: 2.4.1 -> 2.5.1
Date: Wed, 16 Sep 2026 23:41:50 +0000
Message-ID: <564054.patch.85449ed2adba@nixpkgs.nixlore.dev>
In-Reply-To: <564054@nixpkgs.nixlore.dev>
References: <564054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564054/commits/85449ed2adbae0e6b1316c9c1304e01a35333efc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/convertdate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/convertdate/default.nix b/pkgs/development/python-modules/convertdate/default.nix
index 009efacb0e7f..c222eaed29a8 100644
--- a/pkgs/development/python-modules/convertdate/default.nix
+++ b/pkgs/development/python-modules/convertdate/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "convertdate";
-  version = "2.4.1";
+  version = "2.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fitnr";
     repo = "convertdate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YgLKUSg95j9rRejkmep+Levy5Rvnl/kXEiXuS7hazbY=";
+    hash = "sha256-zxcEIqCdEIG+tRGGFqeZDy2DNLbq/CNifK35bRyqEcU=";
   };
 
   build-system = [ setuptools ];
