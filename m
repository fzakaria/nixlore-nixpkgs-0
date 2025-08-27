From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.panphon: update dependencies
Date: Wed, 27 Aug 2025 20:34:57 +0000
Message-ID: <437661.patch.a344c8b1d465@nixpkgs.nixlore.dev>
In-Reply-To: <437661@nixpkgs.nixlore.dev>
References: <437661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437661/commits/a344c8b1d4655af8b5d167442c0792d83150d045
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/panphon/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/panphon/default.nix b/pkgs/development/python-modules/panphon/default.nix
index 183d440da9de..0fed2124ee78 100644
--- a/pkgs/development/python-modules/panphon/default.nix
+++ b/pkgs/development/python-modules/panphon/default.nix
@@ -13,6 +13,7 @@
   numpy,
   editdistance,
   munkres,
+  pandas,
   levenshtein,
 }:
 
@@ -35,6 +36,7 @@ buildPythonPackage rec {
     numpy
     editdistance
     munkres
+    pandas
     levenshtein # need for align_wordlists.py script
   ];
 
