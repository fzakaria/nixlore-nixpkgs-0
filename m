From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdgmenumaker: 2.4 -> 2.5
Date: Tue, 04 Aug 2026 04:11:20 +0000
Message-ID: <549020.patch.a50a809e8386@nixpkgs.nixlore.dev>
In-Reply-To: <549020@nixpkgs.nixlore.dev>
References: <549020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549020/commits/a50a809e83863aefdf80305954d6bd470f4fd05f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdgmenumaker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xd/xdgmenumaker/package.nix b/pkgs/by-name/xd/xdgmenumaker/package.nix
index a30cab4cfa25..26b83314148e 100644
--- a/pkgs/by-name/xd/xdgmenumaker/package.nix
+++ b/pkgs/by-name/xd/xdgmenumaker/package.nix
@@ -13,13 +13,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "xdgmenumaker";
-  version = "2.4";
+  version = "2.5";
 
   src = fetchFromGitHub {
     owner = "gapan";
     repo = "xdgmenumaker";
     rev = finalAttrs.version;
-    sha256 = "rh1rRgbw8uqii4oN3XXNNKsWam1d8TY0qGceHERlG1k=";
+    sha256 = "12YPt1yNbzPnFhT/2rkmbuWkAuIOwsH4J1uQBwmu+yA=";
   };
 
   pyproject = false;
