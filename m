From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openccu-loom-types: 0.1.53 -> 0.3.3
Date: Mon, 20 Jul 2026 06:53:40 +0000
Message-ID: <543725.patch.0ec1a6b992ef@nixpkgs.nixlore.dev>
In-Reply-To: <543725@nixpkgs.nixlore.dev>
References: <543725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543725/commits/0ec1a6b992effb0f77e345505f2ea2bdac913e3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/openccu-loom-types/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-loom-types/default.nix b/pkgs/development/python-modules/openccu-loom-types/default.nix
index be68cd180293..171851117e26 100644
--- a/pkgs/development/python-modules/openccu-loom-types/default.nix
+++ b/pkgs/development/python-modules/openccu-loom-types/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-loom-types";
-  version = "0.1.53";
+  version = "0.3.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     owner = "SukramJ";
     repo = "openccu-loom-types";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WoNB/xYE24qfmCSflWqgPp9FVDdCTAdOylOiOL5byMI=";
+    hash = "sha256-67OVl9+cP+/CmlwzfdwVYzWhL/XDQ8zE8ZLyU1bSm0s=";
   };
 
   build-system = [ setuptools ];
