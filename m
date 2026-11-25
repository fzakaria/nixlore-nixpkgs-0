From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] expat: 2.10.0 -> 2.11.0
Date: Wed, 25 Nov 2026 06:30:27 +0000
Message-ID: <592855.patch.231c5ea6b99c@nixpkgs.nixlore.dev>
In-Reply-To: <592855@nixpkgs.nixlore.dev>
References: <592855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592855/commits/231c5ea6b99c806ad42f523ab0d0261ba691c192
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blog: https://blog.hartwork.org/posts/expat-2-11-0-released/
changelog: https://github.com/libexpat/libexpat/blob/R_2_11_0/expat/Changes
diff: https://github.com/libexpat/libexpat/compare/R_2_10_0...R_2_11_0

Fixes: CVE-2026-124317, CVE-2026-128241, CVE-2026-134703
(cherry picked from commit 37fa0caf8c565f57b0d4fb92c94a5406e8719bef)
---
 pkgs/by-name/ex/expat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/expat/package.nix b/pkgs/by-name/ex/expat/package.nix
index 429588cae9fb..a13201979027 100644
--- a/pkgs/by-name/ex/expat/package.nix
+++ b/pkgs/by-name/ex/expat/package.nix
@@ -23,13 +23,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "expat";
-  version = "2.10.0";
+  version = "2.11.0";
 
   src = fetchurl {
     url =
       with finalAttrs;
       "https://github.com/libexpat/libexpat/releases/download/${tagFor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-xiS6KZj8Zd8RY6SWQf8/mrcxOLEWQdkshr7g+wGxvH8=";
+    hash = "sha256-YedhS2AiAcKKGJ2v7nj1vOruGSu95GqTB1L/Cc9VQvo=";
   };
 
   strictDeps = true;
