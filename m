From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reticulated: 1.0.2 -> 1.0.3
Date: Fri, 26 Jun 2026 17:01:38 +0000
Message-ID: <535739.patch.e7c377cad513@nixpkgs.nixlore.dev>
In-Reply-To: <535739@nixpkgs.nixlore.dev>
References: <535739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535739/commits/e7c377cad5134ee509f569ca0cd04abdb97cbcff
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reticulated/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reticulated/package.nix b/pkgs/by-name/re/reticulated/package.nix
index 798e02fca3c6..417a86f40c50 100644
--- a/pkgs/by-name/re/reticulated/package.nix
+++ b/pkgs/by-name/re/reticulated/package.nix
@@ -7,15 +7,15 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "reticulated";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "RFnexus";
     repo = "reticulated";
-    tag = finalAttrs.version;
-    hash = "sha256-55eK9AObUw8JLn4sNC5O8dNrfscwTwQpkVQAR+O9Lcw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-02vdSKAEb59VucoDe5M+uSiNdyMybfQnhCr+LzGyNT0=";
   };
 
   postPatch = ''
