From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotonoha: 0.2.3 -> 0.3.1
Date: Mon, 26 Oct 2026 18:40:35 +0000
Message-ID: <579341.patch.4e0ce48a0268@nixpkgs.nixlore.dev>
In-Reply-To: <579341@nixpkgs.nixlore.dev>
References: <579341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579341/commits/4e0ce48a026891450af11e2779c1eb1a3e09d65d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotonoha/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kotonoha/package.nix b/pkgs/by-name/ko/kotonoha/package.nix
index a7f79bf5a000..347f58f0bdec 100644
--- a/pkgs/by-name/ko/kotonoha/package.nix
+++ b/pkgs/by-name/ko/kotonoha/package.nix
@@ -14,7 +14,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "kotonoha";
-  version = "0.2.3";
+  version = "0.3.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "locez";
     repo = "kotonoha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-17NDzRpLFV1P31Uk0DouhV5i9HdMoCQhsH4vD3MZJYc=";
+    hash = "sha256-4S1ervaJ1RJPN+on4RqEYAffkVVQng/cxCRWc+QRuDo=";
   };
 
   build-system = [ python3Packages.scikit-build-core ];
