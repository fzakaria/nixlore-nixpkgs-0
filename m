From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdgmenumaker: 2.5 -> 2.6
Date: Sun, 29 Nov 2026 06:47:44 +0000
Message-ID: <594915.patch.20d5203f33c0@nixpkgs.nixlore.dev>
In-Reply-To: <594915@nixpkgs.nixlore.dev>
References: <594915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594915/commits/20d5203f33c007f6532582e0535449c0456b7dbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdgmenumaker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xd/xdgmenumaker/package.nix b/pkgs/by-name/xd/xdgmenumaker/package.nix
index 26b83314148e..63ea2bdf1b23 100644
--- a/pkgs/by-name/xd/xdgmenumaker/package.nix
+++ b/pkgs/by-name/xd/xdgmenumaker/package.nix
@@ -13,13 +13,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "xdgmenumaker";
-  version = "2.5";
+  version = "2.6";
 
   src = fetchFromGitHub {
     owner = "gapan";
     repo = "xdgmenumaker";
     rev = finalAttrs.version;
-    sha256 = "12YPt1yNbzPnFhT/2rkmbuWkAuIOwsH4J1uQBwmu+yA=";
+    sha256 = "bSFUiLkTLOQWpB+/pZoa+w61BnmCWXIv0hhP+Cm5oL4=";
   };
 
   pyproject = false;
