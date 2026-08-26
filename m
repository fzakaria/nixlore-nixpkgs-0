From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hfst: 3.17.2 -> 3.17.3
Date: Wed, 26 Aug 2026 10:50:58 +0000
Message-ID: <556697.patch.a30e4cf80ac6@nixpkgs.nixlore.dev>
In-Reply-To: <556697@nixpkgs.nixlore.dev>
References: <556697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556697/commits/a30e4cf80ac62526eeb96cee57a17eca37491ce7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hf/hfst/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hf/hfst/package.nix b/pkgs/by-name/hf/hfst/package.nix
index 1defad53ef56..438beb5e29d0 100644
--- a/pkgs/by-name/hf/hfst/package.nix
+++ b/pkgs/by-name/hf/hfst/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hfst";
-  version = "3.17.2";
+  version = "3.17.3";
 
   src = fetchFromGitHub {
     owner = "hfst";
     repo = "hfst";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6XtDz0pyB34fyCAEHAT8NX+mnRfYSsiYBif/iURMCs0=";
+    hash = "sha256-inDLCRiFTLhZTbxBN4/6WCoDvkqgfhlarhtRy17Zdw4=";
   };
 
   nativeBuildInputs = [
