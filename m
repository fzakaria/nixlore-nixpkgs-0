From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettier: 3.9.9 -> 3.9.10
Date: Sun, 11 Oct 2026 22:13:14 +0000
Message-ID: <572986.patch.e7ef1276d7eb@nixpkgs.nixlore.dev>
In-Reply-To: <572986@nixpkgs.nixlore.dev>
References: <572986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572986/commits/e7ef1276d7eb2671dd192fc379f680fef5109294
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index bac7123aaafc..606db0708ed3 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -75,7 +75,7 @@ let
         pathAbsoluteFallback -> ${pathAbsoluteFallback}
       '' throw "${plugin.pname}: does not provide parse-able entry point";
 
-  yarnHash = "sha256-ItLl8OwgeVahBtMvI2z8uA9EvPgS3tNWG8Q/uHGtDy0=";
+  yarnHash = "sha256-La05mhMuChvjSPFjOXPJqCaXx7BvE6Ixdjc9OHIP6y0=";
 
   prettier-oxc-wasm-parser = stdenv.mkDerivation (finalAttrs: {
     pname = "binding-wasm32-wasi";
@@ -135,13 +135,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prettier";
-  version = "3.9.9";
+  version = "3.9.10";
 
   src = fetchFromGitHub {
     owner = "prettier";
     repo = "prettier";
     tag = finalAttrs.version;
-    hash = "sha256-gze2a42OGrEEInH4ca9V8rcNWMiaAcDo+TZ2Wq/KYJE=";
+    hash = "sha256-Pass0h0ghhULy4eMuILfBlRnQsOKIdhBrVrCDPthKek=";
   };
 
   missingHashes = ./missing-hashes.json;
