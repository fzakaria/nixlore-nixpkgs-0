From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pitchfork: 2.32.2 -> 2.35.0
Date: Fri, 20 Nov 2026 09:55:46 +0000
Message-ID: <590788.patch.35b655026ecc@nixpkgs.nixlore.dev>
In-Reply-To: <590788@nixpkgs.nixlore.dev>
References: <590788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590788/commits/35b655026ecc619d80376b785afef52c7cfce594
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pitchfork/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/pitchfork/package.nix b/pkgs/by-name/pi/pitchfork/package.nix
index 75df121dd3e6..0e8869969ac8 100644
--- a/pkgs/by-name/pi/pitchfork/package.nix
+++ b/pkgs/by-name/pi/pitchfork/package.nix
@@ -52,7 +52,7 @@ rustPlatform.buildRustPackage (
   in
   {
     pname = "pitchfork";
-    version = "2.32.2";
+    version = "2.35.0";
 
     __structuredAttrs = true;
 
@@ -60,10 +60,10 @@ rustPlatform.buildRustPackage (
       owner = "jdx";
       repo = "pitchfork";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-uWyhsGCr3vSdy8EwLj0Orb8br+pQEH19r1+CbvVTrQw=";
+      hash = "sha256-SH56vOVNY7So5+9D3ua4h59obm7cXtCA3FZ7vZNBXl8=";
     };
 
-    cargoHash = "sha256-0UBgpmDFUouT9vtw0G/StZBgICCQiP5jfEUqtac5kM8=";
+    cargoHash = "sha256-7qHMYaCugXLoGhv1a8TO7qjiqgW9R8Y6haRiD0WQIzg=";
 
     cargoDeps = rustPlatform.fetchCargoVendor {
       inherit (finalAttrs) pname src version;
@@ -75,7 +75,7 @@ rustPlatform.buildRustPackage (
       inherit pnpm;
       sourceRoot = "${finalAttrs.src.name}/ui";
       fetcherVersion = 3;
-      hash = "sha256-/XbMChPNLO9aHly6PATVRpaMTpvQz01fNQbG7vsraMo=";
+      hash = "sha256-9BlYgqms+apXzsvHROJVoPn1Rf4cc4AS/LarLTvvRSk=";
     };
 
     nativeBuildInputs = [ pkg-config ];
