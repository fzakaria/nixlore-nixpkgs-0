From: "Ivet Galabova" <galabovaa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] highs: 1.14.0 -> 1.16.0
Date: Mon, 16 Nov 2026 00:18:04 +0000
Message-ID: <588814.patch.cbc3329f00b2@nixpkgs.nixlore.dev>
In-Reply-To: <588814@nixpkgs.nixlore.dev>
References: <588814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588814/commits/cbc3329f00b2034b7357438cdacf7760b287534d
X-GitHub-Login: galabovaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/highs/package.nix b/pkgs/by-name/hi/highs/package.nix
index b52dfbe9e6ec..54d117375cb9 100644
--- a/pkgs/by-name/hi/highs/package.nix
+++ b/pkgs/by-name/hi/highs/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highs";
-  version = "1.14.0";
+  version = "1.16.0";
 
   src = fetchFromGitHub {
     owner = "ERGO-Code";
     repo = "HiGHS";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0KmA5B2g3AFCxMbN9gHdXxAEftZglhQKOqj1/TMxxps=";
+    hash = "sha256-kbkSlzIcgQx1cxY5BbHtzsBENtbMpYKmRAk0o1GkEuA=";
   };
 
   strictDeps = true;
