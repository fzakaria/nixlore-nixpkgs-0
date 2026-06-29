From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] tdlib-purple: update to 2.1.1
Date: Mon, 29 Jun 2026 17:17:44 +0000
Message-ID: <536731.patch.1e81f43b1fec@nixpkgs.nixlore.dev>
In-Reply-To: <536731@nixpkgs.nixlore.dev>
References: <536731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536731/commits/1e81f43b1fece4b0bda70c7aff638235f08cf520
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pidgin/pidgin-plugins/tdlib-purple/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
index 73b94013cb0f..c1b373f813d5 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tdlib-purple";
-  version = "2.0.1";
+  version = "2.1.1";
 
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "adrighem";
     repo = "tdlib-purple";
     tag = "tdlib-purple-v${finalAttrs.version}";
-    hash = "sha256-jWUXBBfpUE/fShLsy7MKsrCFa9tRyl+pLTLVWLNAceE=";
+    hash = "sha256-8e4m+P20iM3FOZrmWzIm7/bIrohmyN2M1R2cJa+7ruA=";
   };
 
   preConfigure = ''
