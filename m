From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Package.hypchat: set license
Date: Mon, 04 May 2026 11:34:42 +0000
Message-ID: <516470.patch.233be79f8081@nixpkgs.nixlore.dev>
In-Reply-To: <516470@nixpkgs.nixlore.dev>
References: <516470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516470/commits/233be79f808156adf8aac56138f17e859474c50f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/RidersDiscountCom/HypChat/blob/master/COPYING
---
 pkgs/development/python-modules/hypchat/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/hypchat/default.nix b/pkgs/development/python-modules/hypchat/default.nix
index a1e3a703955d..3842d10d8dca 100644
--- a/pkgs/development/python-modules/hypchat/default.nix
+++ b/pkgs/development/python-modules/hypchat/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   buildPythonPackage,
   pythonAtLeast,
   fetchPypi,
@@ -24,4 +25,8 @@ buildPythonPackage rec {
     six
     python-dateutil
   ];
+
+  meta = {
+    license = lib.licenses.mit;
+  };
 }
