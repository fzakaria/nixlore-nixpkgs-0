From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddx: 1.0.2 -> 1.1.0
Date: Thu, 10 Dec 2026 04:27:31 +0000
Message-ID: <600149.patch.c3fd60453a01@nixpkgs.nixlore.dev>
In-Reply-To: <600149@nixpkgs.nixlore.dev>
References: <600149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600149/commits/c3fd60453a010bae131563ced14d71be8c0220d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddx/package.nix b/pkgs/by-name/dd/ddx/package.nix
index 9d1b4bc76bc4..028a3eb3475f 100644
--- a/pkgs/by-name/dd/ddx/package.nix
+++ b/pkgs/by-name/dd/ddx/package.nix
@@ -16,7 +16,7 @@ assert !(lapack.isILP64);
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ddx";
-  version = "1.0.2";
+  version = "1.1.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ddsolvation";
     repo = "ddX";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-JPqeDtHhN7bBHbSZ9UFnoBNm+RvmaWptzXBeDvifFl4=";
+    hash = "sha256-8l6qpTJa0FHgPk0QNmRhXJbW0AiSCuqOCik5yyshJvg=";
   };
 
   postPatch = ''
