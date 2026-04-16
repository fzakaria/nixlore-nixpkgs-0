From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] vte: update fmt
Date: Thu, 16 Apr 2026 19:11:11 +0000
Message-ID: <510690.patch.899db39bbe86@nixpkgs.nixlore.dev>
In-Reply-To: <510690@nixpkgs.nixlore.dev>
References: <510690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510690/commits/899db39bbe8638421cbe4eb06c4bd51fcaad62af
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vte/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vt/vte/package.nix b/pkgs/by-name/vt/vte/package.nix
index 710b78aaa85c..2aefc4c2d3eb 100644
--- a/pkgs/by-name/vt/vte/package.nix
+++ b/pkgs/by-name/vt/vte/package.nix
@@ -23,7 +23,7 @@
   pango,
   pcre2,
   cairo,
-  fmt_11,
+  fmt,
   fribidi,
   lz4,
   icu,
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     cairo
-    fmt_11
+    fmt
     fribidi
     gnutls
     pango # duplicated with propagatedBuildInputs to support gtkVersion == null
