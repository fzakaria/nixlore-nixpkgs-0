From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reqif: 0.1.0 -> 0.1.1
Date: Thu, 26 Nov 2026 14:13:36 +0000
Message-ID: <593650.patch.de0a422f2282@nixpkgs.nixlore.dev>
In-Reply-To: <593650@nixpkgs.nixlore.dev>
References: <593650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593650/commits/de0a422f2282c691d49c89c75f4ccf7388ad68d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reqif/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reqif/default.nix b/pkgs/development/python-modules/reqif/default.nix
index 1320c2b398f3..b7fd8a922bc6 100644
--- a/pkgs/development/python-modules/reqif/default.nix
+++ b/pkgs/development/python-modules/reqif/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "reqif";
-  version = "0.1.0";
+  version = "0.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strictdoc-project";
     repo = "reqif";
     tag = finalAttrs.version;
-    hash = "sha256-aMjq2x9/aC7HRDL2T2v/yvz+TP+AAKSY3e/TmboKq9Q=";
+    hash = "sha256-e6VG3UYx/wbo+noDflHjAywzRgrA7RwC0/kJq55Wjzs=";
   };
 
   postPatch = ''
