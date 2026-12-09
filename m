From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdgmenumaker: 2.6 -> 2.7
Date: Wed, 09 Dec 2026 00:54:11 +0000
Message-ID: <599652.patch.e871a977a103@nixpkgs.nixlore.dev>
In-Reply-To: <599652@nixpkgs.nixlore.dev>
References: <599652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599652/commits/e871a977a103f279d06dfd4055241260809f9cad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdgmenumaker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xd/xdgmenumaker/package.nix b/pkgs/by-name/xd/xdgmenumaker/package.nix
index 63ea2bdf1b23..13e340c4a0e1 100644
--- a/pkgs/by-name/xd/xdgmenumaker/package.nix
+++ b/pkgs/by-name/xd/xdgmenumaker/package.nix
@@ -13,13 +13,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "xdgmenumaker";
-  version = "2.6";
+  version = "2.7";
 
   src = fetchFromGitHub {
     owner = "gapan";
     repo = "xdgmenumaker";
     rev = finalAttrs.version;
-    sha256 = "bSFUiLkTLOQWpB+/pZoa+w61BnmCWXIv0hhP+Cm5oL4=";
+    sha256 = "T0idkglBloxI7q85eaC1lwibxb+gc7OJLfePjY4S32A=";
   };
 
   pyproject = false;
