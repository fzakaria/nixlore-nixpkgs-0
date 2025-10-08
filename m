From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] libfolia: 1.7 -> 2.21.1
Date: Wed, 08 Oct 2025 18:49:10 +0000
Message-ID: <450024.patch.c03e5d319394@nixpkgs.nixlore.dev>
In-Reply-To: <450024@nixpkgs.nixlore.dev>
References: <450024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450024/commits/c03e5d3193944313b10589034e6bcef4c0845bbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace icu60 with icu.
---
 pkgs/by-name/li/libfolia/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libfolia/package.nix b/pkgs/by-name/li/libfolia/package.nix
index a428f7e1d232..60c68056170a 100644
--- a/pkgs/by-name/li/libfolia/package.nix
+++ b/pkgs/by-name/li/libfolia/package.nix
@@ -8,7 +8,7 @@
   pkg-config,
   autoconf-archive,
   libxml2,
-  icu60,
+  icu,
   bzip2,
   libtar,
   ticcutils,
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfolia";
-  version = "1.7";
+  version = "2.21.1";
 
   src = fetchFromGitHub {
     owner = "LanguageMachines";
     repo = "libfolia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fH+XqTaMf7/8ZA0lwWiD7s7fmGkjni83Q7lv5sh50H4=";
+    hash = "sha256-p1caLiYcmokrjiDXLEkPpTOIPIR8Ofv/JsRkHs4PsPE=";
   };
 
   nativeBuildInputs = [
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoconf-archive
     libtar
     libxml2
-    icu60
+    icu
     ticcutils
   ];
 
