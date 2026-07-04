From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.iometer: 1.0.1 -> 1.0.2
Date: Sat, 04 Jul 2026 22:49:46 +0000
Message-ID: <538525.patch.b717ae01fc2f@nixpkgs.nixlore.dev>
In-Reply-To: <538525@nixpkgs.nixlore.dev>
References: <538525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538525/commits/b717ae01fc2f39ac509a3eb1833151eeef9d4305
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/iometer-gmbh/iometer.py/releases/tag/v1.0.2
---
 pkgs/development/python-modules/iometer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/iometer/default.nix b/pkgs/development/python-modules/iometer/default.nix
index 932fe4fc0e8d..25cf8f9c137f 100644
--- a/pkgs/development/python-modules/iometer/default.nix
+++ b/pkgs/development/python-modules/iometer/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iometer";
-  version = "1.0.1";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iometer-gmbh";
     repo = "iometer.py";
-    tag = finalAttrs.version;
-    hash = "sha256-ksf/nZHv4/JRHo5OrFp6lgPF62DD37ELFfUVkL+TDEo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-50tq+z1+8CX58Yj6GztYXStHMG+IncOHDgwK8WhxVcQ=";
   };
 
   build-system = [ poetry-core ];
