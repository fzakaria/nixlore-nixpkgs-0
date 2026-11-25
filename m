From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.css-parser: 1.1.1 -> 1.1.2
Date: Wed, 25 Nov 2026 00:23:10 +0000
Message-ID: <592749.patch.5d8616563abb@nixpkgs.nixlore.dev>
In-Reply-To: <592749@nixpkgs.nixlore.dev>
References: <592749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592749/commits/5d8616563abb72eb2879e8439e9ab2da9500c611
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/css-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/css-parser/default.nix b/pkgs/development/python-modules/css-parser/default.nix
index 47b53efa4ff7..49642dd85467 100644
--- a/pkgs/development/python-modules/css-parser/default.nix
+++ b/pkgs/development/python-modules/css-parser/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "css-parser";
-  version = "1.1.1";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ebook-utils";
     repo = "css-parser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RD2ORq/4Sj1Pv53YDiv3XUu0hpJqrIFQpeKkDFR5JBQ=";
+    hash = "sha256-86RDKvItKGaytPyLbbZIu1Qf9IEzRMJ/a0ROI4VCRUY=";
   };
 
   build-system = [ setuptools ];
