From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.simp-sexp: 0.3.1 -> 0.3.2
Date: Mon, 09 Nov 2026 21:09:18 +0000
Message-ID: <585692.patch.03947ad12784@nixpkgs.nixlore.dev>
In-Reply-To: <585692@nixpkgs.nixlore.dev>
References: <585692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585692/commits/03947ad12784f664b178271584eb17e54adbbe8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simp-sexp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simp-sexp/default.nix b/pkgs/development/python-modules/simp-sexp/default.nix
index 1de9a4feeeac..0ecf39e561b5 100644
--- a/pkgs/development/python-modules/simp-sexp/default.nix
+++ b/pkgs/development/python-modules/simp-sexp/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "simp-sexp";
-  version = "0.3.1";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "simp_sexp";
     inherit (finalAttrs) version;
-    hash = "sha256-/oX60pEHmrW8oYHCKCguJbwN9wdBwN7lk6Qha4eYC1o=";
+    hash = "sha256-Xo7inlsq4sdyec8OdgFP+uIaVLV7ExWgcAnn1PjkEgs=";
   };
 
   build-system = [ setuptools ];
