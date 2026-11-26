From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] barbicanclient: use default python3
Date: Thu, 26 Nov 2026 21:21:54 +0000
Message-ID: <593855.patch.d16f50ca8d25@nixpkgs.nixlore.dev>
In-Reply-To: <593855@nixpkgs.nixlore.dev>
References: <593855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593855/commits/d16f50ca8d2589679c055ddfe1a3885e4755e6e5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b858e234115..dc833b5663f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5842,7 +5842,7 @@ with pkgs;
   openstackclient-full = openstackclient.overridePythonAttrs (oldAttrs: {
     dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.cli-plugins;
   });
-  barbicanclient = with python313Packages; toPythonApplication python-barbicanclient;
+  barbicanclient = with python3Packages; toPythonApplication python-barbicanclient;
   glanceclient = with python313Packages; toPythonApplication python-glanceclient;
   heatclient = with python313Packages; toPythonApplication python-heatclient;
   ironicclient = with python313Packages; toPythonApplication python-ironicclient;
