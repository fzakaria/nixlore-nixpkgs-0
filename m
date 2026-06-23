From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.xhtml2pdf: unpin reportlab
Date: Tue, 23 Jun 2026 22:47:45 +0000
Message-ID: <534761.patch.d8b65b876780@nixpkgs.nixlore.dev>
In-Reply-To: <534761@nixpkgs.nixlore.dev>
References: <534761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534761/commits/d8b65b8767803d5e9bc4ba567c47b2ceb6e0d185
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xhtml2pdf/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/xhtml2pdf/default.nix b/pkgs/development/python-modules/xhtml2pdf/default.nix
index 9c67b7f598b8..0e878304b921 100644
--- a/pkgs/development/python-modules/xhtml2pdf/default.nix
+++ b/pkgs/development/python-modules/xhtml2pdf/default.nix
@@ -31,6 +31,10 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  pythonRelaxDeps = [
+    "reportlab"
+  ];
+
   dependencies = [
     arabic-reshaper
     html5lib
