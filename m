From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utpm: 0.3.0 -> 0.4.1
Date: Fri, 23 Oct 2026 01:08:57 +0000
Message-ID: <577597.patch.a3e32eff88a8@nixpkgs.nixlore.dev>
In-Reply-To: <577597@nixpkgs.nixlore.dev>
References: <577597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577597/commits/a3e32eff88a83b965de27f576e2578dc8a65007a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utpm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ut/utpm/package.nix b/pkgs/by-name/ut/utpm/package.nix
index 958ec5582adb..cd47fe4883e8 100644
--- a/pkgs/by-name/ut/utpm/package.nix
+++ b/pkgs/by-name/ut/utpm/package.nix
@@ -11,16 +11,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "utpm";
-  version = "0.3.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "typst-community";
     repo = "utpm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MGvPj+qF05zc2rPf1LxWVIpkZGOoDj09UfCZbQ/lBOM=";
+    hash = "sha256-zCULbcQi62uMDN39wk98R1qlgBSeAHgIML39S+HeVbY=";
   };
 
-  cargoHash = "sha256-eWEriaKakEIORrQgcD5hrvSVfGRS2kU8GKNAOTIFCo0=";
+  cargoHash = "sha256-Le0rVPHgtEbB3UjqUXn3NWthI2cVGH28qZSJz0o6Vlg=";
 
   env.OPENSSL_NO_VENDOR = 1;
 
