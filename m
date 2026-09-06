From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtlsrpt: 0.5.0 -> 0.5.1
Date: Sun, 06 Sep 2026 20:40:23 +0000
Message-ID: <560680.patch.c457037b28de@nixpkgs.nixlore.dev>
In-Reply-To: <560680@nixpkgs.nixlore.dev>
References: <560680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560680/commits/c457037b28de3cfdd182f026e21ec5f8788fb65a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/sys4/libtlsrpt/releases/tag/v0.5.1
---
 pkgs/by-name/li/libtlsrpt/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libtlsrpt/package.nix b/pkgs/by-name/li/libtlsrpt/package.nix
index ba0a7670a037..2d9c8a5ffc05 100644
--- a/pkgs/by-name/li/libtlsrpt/package.nix
+++ b/pkgs/by-name/li/libtlsrpt/package.nix
@@ -3,11 +3,12 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  asciidoctor,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtlsrpt";
-  version = "0.5.0";
+  version = "0.5.1";
 
   outputs = [
     "out"
@@ -19,10 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "sys4";
     repo = "libtlsrpt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h7bWxxllKFj8+/FfC4yHSmz+Qij1BcgV4OCQZr1OkA8=";
+    hash = "sha256-U11VMaLGnWMe4EALaOQUFJ35hDUX2jAYadGJNYDpeK0=";
   };
 
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [
+    autoreconfHook
+    asciidoctor
+  ];
 
   separateDebugInfo = true;
 
