From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expat: 2.8.5 -> 2.9.0
Date: Mon, 05 Oct 2026 18:26:15 +0000
Message-ID: <570578.patch.423b44cab89f@nixpkgs.nixlore.dev>
In-Reply-To: <570578@nixpkgs.nixlore.dev>
References: <570578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570578/commits/423b44cab89fd26bbebe40f5cf21b72664e52c15
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blog: https://blog.hartwork.org/posts/expat-2-9-0-released/
changelog: https://github.com/libexpat/libexpat/blob/R_2_9_0/expat/Changes
diff: https://github.com/libexpat/libexpat/compare/R_2_8_5...R_2_9_0

Fixes: CVE-2026-77214, CVE-2026-102633
---
 pkgs/by-name/ex/expat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/expat/package.nix b/pkgs/by-name/ex/expat/package.nix
index 86590a2c5744..42023c209a12 100644
--- a/pkgs/by-name/ex/expat/package.nix
+++ b/pkgs/by-name/ex/expat/package.nix
@@ -23,13 +23,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "expat";
-  version = "2.8.5";
+  version = "2.9.0";
 
   src = fetchurl {
     url =
       with finalAttrs;
       "https://github.com/libexpat/libexpat/releases/download/${tagFor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-HnJ7iTPsUad6mp2a/PjmiLzkXZB8E+Nqtzk/425wMYI=";
+    hash = "sha256-HmNxhizDGZmzaMO4m0mZTwZ34bq18bK4WuN0H12AMFE=";
   };
 
   strictDeps = true;
