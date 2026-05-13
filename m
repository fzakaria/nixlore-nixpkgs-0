From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bchoppr: 1.12.6 -> 1.12.8
Date: Wed, 13 May 2026 12:00:43 +0000
Message-ID: <519767.patch.141327f91792@nixpkgs.nixlore.dev>
In-Reply-To: <519767@nixpkgs.nixlore.dev>
References: <519767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519767/commits/141327f917921ea1ac61c4acb55576f24a18b6e2
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bchoppr/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bc/bchoppr/package.nix b/pkgs/by-name/bc/bchoppr/package.nix
index b2a2813b7c99..8ced99d2f1b3 100644
--- a/pkgs/by-name/bc/bchoppr/package.nix
+++ b/pkgs/by-name/bc/bchoppr/package.nix
@@ -6,17 +6,19 @@
   cairo,
   libx11,
   lv2,
+  libsndfile,
+  cpio,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bchoppr";
-  version = "1.12.6";
+  version = "1.12.8";
 
   src = fetchFromGitHub {
     owner = "sjaehn";
     repo = "bchoppr";
     tag = finalAttrs.version;
-    hash = "sha256-/aLoLUpWu66VKd9lwjli+FZZctblrZUPSEsdYH85HwQ=";
+    hash = "sha256-zbRriQ5pcoQ1Hi1gux2kM260kGxFzng251og/niUiLQ=";
     fetchSubmodules = true;
   };
 
@@ -25,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
     libx11
     lv2
+    libsndfile
+    cpio
   ];
 
   installFlags = [ "PREFIX=$(out)" ];
