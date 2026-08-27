From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-webencodings: 0.5.0.20260408 -> 0.6.0.20260827
Date: Thu, 27 Aug 2026 20:12:14 +0000
Message-ID: <557151.patch.7e46d964a3e6@nixpkgs.nixlore.dev>
In-Reply-To: <557151@nixpkgs.nixlore.dev>
References: <557151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557151/commits/7e46d964a3e6feed8cb656c363928a639e5eb43e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/types-webencodings/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-webencodings/default.nix b/pkgs/development/python-modules/types-webencodings/default.nix
index e8ae2202cfdb..e40b11b53324 100644
--- a/pkgs/development/python-modules/types-webencodings/default.nix
+++ b/pkgs/development/python-modules/types-webencodings/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-webencodings";
-  version = "0.5.0.20260408";
+  version = "0.6.0.20260827";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_webencodings";
     inherit (finalAttrs) version;
-    hash = "sha256-KMWWYZ82fkPu45PYX2Po0v22h0xlSo1EHDf4r+KcbQ0=";
+    hash = "sha256-t6jOaBQa4NMY+8R5E38o3CRbpXiuB/bsbONbKU8Ez0E=";
   };
 
   build-system = [ setuptools ];
