From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] mbt: 3.2.16 -> 3.11
Date: Wed, 08 Oct 2025 18:49:14 +0000
Message-ID: <450024.patch.b5133d8c700a@nixpkgs.nixlore.dev>
In-Reply-To: <450024@nixpkgs.nixlore.dev>
References: <450024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450024/commits/b5133d8c700ade9df113fd383144f6249a7617cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add icu dependency (now required).
---
 pkgs/by-name/mb/mbt/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mb/mbt/package.nix b/pkgs/by-name/mb/mbt/package.nix
index 47ddf4d89956..1179e4b22bb8 100644
--- a/pkgs/by-name/mb/mbt/package.nix
+++ b/pkgs/by-name/mb/mbt/package.nix
@@ -10,6 +10,7 @@
   pkg-config,
   autoconf-archive,
   libxml2,
+  icu,
   ticcutils,
   timbl,
   frog,
@@ -17,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mbt";
-  version = "3.2.16";
+  version = "3.11";
 
   src = fetchFromGitHub {
     owner = "LanguageMachines";
     repo = "mbt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O/LhLWgLwDctkRYjds+AM9fGMIRX3eCnJhRIXyVrJ04=";
+    hash = "sha256-7PpUa/WoPMjdADi1ongQkvqSDWPeb1dNsWee2hjGArk=";
   };
 
   nativeBuildInputs = [
@@ -36,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     libtool
     autoconf-archive
     libxml2
+    icu
     ticcutils
     timbl
   ];
