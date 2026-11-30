From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pitchfork: 2.35.0 -> 2.37.0
Date: Mon, 30 Nov 2026 23:48:13 +0000
Message-ID: <595856.patch.cec265d48a76@nixpkgs.nixlore.dev>
In-Reply-To: <595856@nixpkgs.nixlore.dev>
References: <595856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595856/commits/cec265d48a7611d2900bc2bd7fa85a0bd66dbc51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pitchfork/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/pitchfork/package.nix b/pkgs/by-name/pi/pitchfork/package.nix
index 0e8869969ac8..0c1539703e87 100644
--- a/pkgs/by-name/pi/pitchfork/package.nix
+++ b/pkgs/by-name/pi/pitchfork/package.nix
@@ -52,7 +52,7 @@ rustPlatform.buildRustPackage (
   in
   {
     pname = "pitchfork";
-    version = "2.35.0";
+    version = "2.37.0";
 
     __structuredAttrs = true;
 
@@ -60,10 +60,10 @@ rustPlatform.buildRustPackage (
       owner = "jdx";
       repo = "pitchfork";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-SH56vOVNY7So5+9D3ua4h59obm7cXtCA3FZ7vZNBXl8=";
+      hash = "sha256-KQkmvjn1grp2ifopRLPHy3IEn+YFRmht85F7qXHr0FQ=";
     };
 
-    cargoHash = "sha256-7qHMYaCugXLoGhv1a8TO7qjiqgW9R8Y6haRiD0WQIzg=";
+    cargoHash = "sha256-8jhWJZGNLONe7SJYDOKX3uT49ijhHKYxbbGlujmbDIQ=";
 
     cargoDeps = rustPlatform.fetchCargoVendor {
       inherit (finalAttrs) pname src version;
@@ -75,7 +75,7 @@ rustPlatform.buildRustPackage (
       inherit pnpm;
       sourceRoot = "${finalAttrs.src.name}/ui";
       fetcherVersion = 3;
-      hash = "sha256-9BlYgqms+apXzsvHROJVoPn1Rf4cc4AS/LarLTvvRSk=";
+      hash = "sha256-buX2j8eOyVsElpTUjOyS52KUsI8Iu8OWbqgd79JcwqM=";
     };
 
     nativeBuildInputs = [ pkg-config ];
