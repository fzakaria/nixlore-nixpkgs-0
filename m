From: "Nathan Mills" <38995150+Quipyowert2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unvanquished: 0.56.1 -> 0.56.2
Date: Mon, 18 May 2026 08:18:53 +0000
Message-ID: <521482.patch.639b24739fc4@nixpkgs.nixlore.dev>
In-Reply-To: <521482@nixpkgs.nixlore.dev>
References: <521482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521482/commits/639b24739fc4f01e6846a6bf548d6d035bc8e869
X-GitHub-Login: Quipyowert2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://unvanquished.net/unvanquished-0-56-2-quality/
---
 pkgs/by-name/un/unvanquished/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unvanquished/package.nix b/pkgs/by-name/un/unvanquished/package.nix
index 22c065c33a60..bf1133275743 100644
--- a/pkgs/by-name/un/unvanquished/package.nix
+++ b/pkgs/by-name/un/unvanquished/package.nix
@@ -34,7 +34,7 @@
 }:
 
 let
-  version = "0.56.1";
+  version = "0.56.2";
   binary-deps-version = "11";
 
   src = fetchFromGitHub {
@@ -42,7 +42,7 @@ let
     repo = "Unvanquished";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-MIsHW56RYkh5xtidHpBOEwQQSsvGMEdAdGt5fQvqXxQ=";
+    hash = "sha256-+3y9UJAMfMDIO4feHTyb5IWIelRSsH6KF6WAtx7rric=";
   };
 
   unvanquished-binary-deps = stdenv.mkDerivation rec {
@@ -121,7 +121,7 @@ let
     pname = "unvanquished-assets";
     inherit version src;
 
-    outputHash = "sha256-HnWdOvi7fcKmktLVbdUfMnB8v3iHb1t7jEERUcYcxNg=";
+    outputHash = "sha256-lXhzrA30wiNtCvpl4xxrIyl5Vcd4TvSQAuBK73vZXHs=";
     outputHashMode = "recursive";
 
     nativeBuildInputs = [
