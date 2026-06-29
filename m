From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] tdlib-purple: update to 2.0.1
Date: Mon, 29 Jun 2026 17:17:43 +0000
Message-ID: <536731.patch.ca059f5071d0@nixpkgs.nixlore.dev>
In-Reply-To: <536731@nixpkgs.nixlore.dev>
References: <536731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536731/commits/ca059f5071d05f6d9d9afdadc70584e18c356c2a
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

formatting
---
 .../pidgin/pidgin-plugins/tdlib-purple/default.nix          | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
index f35e3c4e1065..73b94013cb0f 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
@@ -9,11 +9,12 @@
   openssl,
   pkg-config,
   gettext,
+  python3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tdlib-purple";
-  version = "1.1.0";
+  version = "2.0.1";
 
   __structuredAttrs = true;
 
@@ -21,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "adrighem";
     repo = "tdlib-purple";
     tag = "tdlib-purple-v${finalAttrs.version}";
-    hash = "sha256-H7fb/kYSjplrazwMbqQD9uLVUadIsn+O810G4Qhx6Rk=";
+    hash = "sha256-jWUXBBfpUE/fShLsy7MKsrCFa9tRyl+pLTLVWLNAceE=";
   };
 
   preConfigure = ''
@@ -36,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     libwebp
     gettext
+    python3
   ];
 
   buildInputs = [
