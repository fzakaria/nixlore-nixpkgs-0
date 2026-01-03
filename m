From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clapper-unwrapped: 0.8.0 -> 0.10.0
Date: Sat, 03 Jan 2026 13:02:46 +0000
Message-ID: <476588.patch.cb949816768b@nixpkgs.nixlore.dev>
In-Reply-To: <476588@nixpkgs.nixlore.dev>
References: <476588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476588/commits/cb949816768b1312b445b1f5d4c440bfd067f81b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1d81fb630f1d9b9ab7a34e64952516548efa8982)
---
 pkgs/by-name/cl/clapper-unwrapped/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clapper-unwrapped/package.nix b/pkgs/by-name/cl/clapper-unwrapped/package.nix
index c5bc14eea542..5e10fd2d4077 100644
--- a/pkgs/by-name/cl/clapper-unwrapped/package.nix
+++ b/pkgs/by-name/cl/clapper-unwrapped/package.nix
@@ -18,11 +18,12 @@
   libmicrodns,
   glib-networking,
   libpeas2,
+  graphviz,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clapper-unwrapped";
-  version = "0.8.0";
+  version = "0.10.0";
 
   outputs = [
     "out"
@@ -34,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Rafostar";
     repo = "clapper";
     tag = finalAttrs.version;
-    hash = "sha256-Yb2fWsdd8jhxkGWKanLn7CAuF4MjyQ27XTrO8ja3hfs=";
+    hash = "sha256-WU004/ea3H0eBYd6XPDsEQaoAuShvZzOu3QOweFvdIo=";
   };
 
   nativeBuildInputs = [
@@ -62,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsoup_3
     libmicrodns
     libpeas2
+    graphviz # for feature "pipeline-preview"
   ];
 
   postPatch = ''
