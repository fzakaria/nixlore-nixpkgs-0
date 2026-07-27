From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noctalia: 5.0.0-beta.5 -> 5.0.0-beta.6
Date: Mon, 27 Jul 2026 23:28:23 +0000
Message-ID: <546480.patch.fcfbd0acaf56@nixpkgs.nixlore.dev>
In-Reply-To: <546480@nixpkgs.nixlore.dev>
References: <546480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546480/commits/fcfbd0acaf562643fd35a9d418d9f3316db5f4f5
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://noctalia.dev/changelogs#v5.0.0-beta.6

Needs libjxl dependency per release notes
---
 pkgs/by-name/no/noctalia/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
index 70e55719d158..60ae7e47d635 100644
--- a/pkgs/by-name/no/noctalia/package.nix
+++ b/pkgs/by-name/no/noctalia/package.nix
@@ -20,6 +20,7 @@
   harfbuzz,
   jemalloc,
   libGL,
+  libjxl,
   libqalculate,
   librsvg,
   libsecret,
@@ -61,13 +62,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "noctalia";
-  version = "5.0.0-beta.5";
+  version = "5.0.0-beta.6";
 
   src = fetchFromGitHub {
     owner = "noctalia-dev";
     repo = "noctalia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iq/Eqx62P/JJDpW7CgEsMWWPwOexIWRKXtqKF/drawA=";
+    hash = "sha256-VJXqeaxCqyMOt/k7ePNoD4nAHdF1eTSuuddmrh/5O6Q=";
   };
 
   strictDeps = true;
@@ -89,6 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     harfbuzz
     jemalloc
     libGL
+    libjxl
     libqalculate
     librsvg
     libsecret
