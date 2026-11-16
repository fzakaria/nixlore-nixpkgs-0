From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yoto-api: 4.5.1 -> 4.6.0
Date: Mon, 16 Nov 2026 23:03:17 +0000
Message-ID: <589220.patch.c65a6fbb7b7e@nixpkgs.nixlore.dev>
In-Reply-To: <589220@nixpkgs.nixlore.dev>
References: <589220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589220/commits/c65a6fbb7b7e371346d7fc8237dd531f9a3acb6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yoto-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yoto-api/default.nix b/pkgs/development/python-modules/yoto-api/default.nix
index d67b9cc1b673..7c77e8b137f3 100644
--- a/pkgs/development/python-modules/yoto-api/default.nix
+++ b/pkgs/development/python-modules/yoto-api/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "yoto-api";
-  version = "4.5.1";
+  version = "4.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cdnninja";
     repo = "yoto_api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5V7lsUxOiatrKZX8Rke9G2Y1Qa0xtI0REE05DekuJBw=";
+    hash = "sha256-cOMGr8+2tM8aiiP9peOhJphpJAR9NOfcC0+sTlAXzmM=";
   };
 
   build-system = [ setuptools ];
