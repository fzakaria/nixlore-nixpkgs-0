From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expat: 2.9.0 -> 2.10.0
Date: Mon, 02 Nov 2026 14:09:00 +0000
Message-ID: <582242.patch.9a7b087c270e@nixpkgs.nixlore.dev>
In-Reply-To: <582242@nixpkgs.nixlore.dev>
References: <582242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582242/commits/9a7b087c270eeea8fe5cbd89c4878d949f0f30bc
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blog: https://blog.hartwork.org/posts/expat-2-10-0-released/
changelog: https://github.com/libexpat/libexpat/blob/R_2_10_0/expat/Changes
diff: https://github.com/libexpat/libexpat/compare/R_2_9_0...R_2_10_0

Fixes: CVE-2026-113351, CVE-2026-115506, CVE-2026-117610, CVE-2026-117610
---
 pkgs/by-name/ex/expat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/expat/package.nix b/pkgs/by-name/ex/expat/package.nix
index 1f36d37af710..429588cae9fb 100644
--- a/pkgs/by-name/ex/expat/package.nix
+++ b/pkgs/by-name/ex/expat/package.nix
@@ -23,13 +23,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "expat";
-  version = "2.9.0";
+  version = "2.10.0";
 
   src = fetchurl {
     url =
       with finalAttrs;
       "https://github.com/libexpat/libexpat/releases/download/${tagFor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-HmNxhizDGZmzaMO4m0mZTwZ34bq18bK4WuN0H12AMFE=";
+    hash = "sha256-xiS6KZj8Zd8RY6SWQf8/mrcxOLEWQdkshr7g+wGxvH8=";
   };
 
   strictDeps = true;
