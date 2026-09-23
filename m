From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotonoha: 0.2.1 -> 0.2.3
Date: Wed, 23 Sep 2026 01:46:42 +0000
Message-ID: <566064.patch.57aca074deff@nixpkgs.nixlore.dev>
In-Reply-To: <566064@nixpkgs.nixlore.dev>
References: <566064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566064/commits/57aca074deff800d7fed20ce0fb85b5cc4f6f610
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotonoha/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kotonoha/package.nix b/pkgs/by-name/ko/kotonoha/package.nix
index 3229209899aa..a7f79bf5a000 100644
--- a/pkgs/by-name/ko/kotonoha/package.nix
+++ b/pkgs/by-name/ko/kotonoha/package.nix
@@ -14,7 +14,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "kotonoha";
-  version = "0.2.1";
+  version = "0.2.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "locez";
     repo = "kotonoha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vym24/K7K4vVFzGnNTCasLkZirsqLRuMNe+vtlDglPQ=";
+    hash = "sha256-17NDzRpLFV1P31Uk0DouhV5i9HdMoCQhsH4vD3MZJYc=";
   };
 
   build-system = [ python3Packages.scikit-build-core ];
