From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uniffi-bindgen: 0.32.2 -> 0.33.0
Date: Thu, 26 Nov 2026 10:13:15 +0000
Message-ID: <593536.patch.84f5610f4be1@nixpkgs.nixlore.dev>
In-Reply-To: <593536@nixpkgs.nixlore.dev>
References: <593536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593536/commits/84f5610f4be125cd6e3c94f1d06e767ca74ed376
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/uniffi-bindgen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/uniffi-bindgen/package.nix b/pkgs/by-name/un/uniffi-bindgen/package.nix
index ebc162aa32bc..c3e21b7c52f9 100644
--- a/pkgs/by-name/un/uniffi-bindgen/package.nix
+++ b/pkgs/by-name/un/uniffi-bindgen/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uniffi-bindgen";
-  version = "0.32.2";
+  version = "0.33.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "uniffi-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zIQ2ktwOI3MYnYinGZO52aJhm1l6SELpdNPcQ84KYsc=";
+    hash = "sha256-K0JqI9VpnR9urSIMxKuAkfiKmAI9qxtNjMK5mJUzZT8=";
   };
 
-  cargoHash = "sha256-6LdW3ZVYqUilmbCLslhSrTt6eVZr1QLgecGVshONKpU=";
+  cargoHash = "sha256-etaH85c3SNtRMPxdsL93H5JMOWqV7ojDzhEWQ2Ht7PI=";
 
   cargoBuildFlags = [
     "-p"
