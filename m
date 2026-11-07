From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] versatiles: add missing dependencies
Date: Sat, 07 Nov 2026 22:48:14 +0000
Message-ID: <584731.patch.8dcff8580ecd@nixpkgs.nixlore.dev>
In-Reply-To: <584731@nixpkgs.nixlore.dev>
References: <584731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584731/commits/8dcff8580ecd69d6953a55f518ca8076d589efc3
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/versatiles/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ve/versatiles/package.nix b/pkgs/by-name/ve/versatiles/package.nix
index 9a14ea31b416..2de44a512d6c 100644
--- a/pkgs/by-name/ve/versatiles/package.nix
+++ b/pkgs/by-name/ve/versatiles/package.nix
@@ -3,6 +3,9 @@
   fetchFromGitHub,
   openssl,
   pkg-config,
+  aws-lc,
+  zstd,
+  sqlite,
   rustPlatform,
   versionCheckHook,
   nix-update-script,
@@ -27,6 +30,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    aws-lc
+    zstd
+    sqlite
   ];
 
   # Needed to get openssl-sys to use pkg-config.
