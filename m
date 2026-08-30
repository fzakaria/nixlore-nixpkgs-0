From: "nolight132" <contact@nolight.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vicinae: 0.27.4 -> 0.28.0
Date: Sun, 30 Aug 2026 21:05:26 +0000
Message-ID: <558163.patch.752b2823fe99@nixpkgs.nixlore.dev>
In-Reply-To: <558163@nixpkgs.nixlore.dev>
References: <558163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558163/commits/752b2823fe990f7e31b7155f0c7ce409f403d0b3
X-GitHub-Login: nolight132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: vicinaehq/vicinae@v0.27.4...v0.28.0

Changelog: https://github.com/vicinaehq/vicinae/releases/tag/v0.28.0
---
 pkgs/by-name/vi/vicinae/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index 8b6b52d1bf82..aa564ef49241 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
-  version = "0.27.4";
+  version = "0.28.0";
 
   src = fetchFromGitHub {
     owner = "vicinaehq";
     repo = "vicinae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SCFAyDbNIXcFRGw0nx2yVY47hMSHzMFAQOsUXdJJ6sc=";
+    hash = "sha256-buyBu6ZTwHmQRExsvVW7NbIxSqLGp4Zi/gPixFG2l6s=";
   };
 
   apiDeps = fetchNpmDeps {
