From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clapper-enhancers: 0.8.3 -> 0.10.0
Date: Sat, 03 Jan 2026 13:02:47 +0000
Message-ID: <476588.patch.3af50cdc001a@nixpkgs.nixlore.dev>
In-Reply-To: <476588@nixpkgs.nixlore.dev>
References: <476588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476588/commits/3af50cdc001a373848e3929543de09aaf209efd9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9ca2a6c5c1f3bc05d321de3234a9f47bfa5c3bfd)
---
 pkgs/by-name/cl/clapper-enhancers/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clapper-enhancers/package.nix b/pkgs/by-name/cl/clapper-enhancers/package.nix
index 39802f3b87fc..96bba08885a2 100644
--- a/pkgs/by-name/cl/clapper-enhancers/package.nix
+++ b/pkgs/by-name/cl/clapper-enhancers/package.nix
@@ -9,6 +9,8 @@
   libpeas2,
   json-glib,
   libsoup_3,
+  libmicrodns,
+  sqlite,
   glib,
   clapper-unwrapped,
   gst_all_1,
@@ -17,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clapper-enhancers";
-  version = "0.8.3";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "Rafostar";
     repo = "clapper-enhancers";
     tag = finalAttrs.version;
-    hash = "sha256-uj0ZZrS2Y896EDWeBsU3Q3S2kFdEg5FQkBOcI97FFWc=";
+    hash = "sha256-9ix58RlJKpNXq7L6hRBySaNA9umxcg52tJmqyv1x1Wg=";
   };
 
   nativeBuildInputs = [
@@ -39,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
     libpeas2
     json-glib
     libsoup_3
+    libmicrodns # for feature "control-hub"
+    sqlite # for feature "recall"
     glib
     clapper-unwrapped
     gst_all_1.gstreamer
