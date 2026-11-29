From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evcc: 0.319.1 -> 0.320.0
Date: Sun, 29 Nov 2026 11:58:49 +0000
Message-ID: <595002.patch.f199524a3971@nixpkgs.nixlore.dev>
In-Reply-To: <595002@nixpkgs.nixlore.dev>
References: <595002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595002/commits/f199524a39714068a07e97b0ebe74d9ad166fa59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evcc/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ev/evcc/package.nix b/pkgs/by-name/ev/evcc/package.nix
index def6d13c1383..1fb22ed839b8 100644
--- a/pkgs/by-name/ev/evcc/package.nix
+++ b/pkgs/by-name/ev/evcc/package.nix
@@ -17,16 +17,16 @@
 }:
 
 let
-  version = "0.319.1";
+  version = "0.320.0";
 
   src = fetchFromGitHub {
     owner = "evcc-io";
     repo = "evcc";
     tag = version;
-    hash = "sha256-F0LRzAft48AJVuo2wThH9P3nYMfqJaiwysygy8wW1v0=";
+    hash = "sha256-CMdAr0v+HKsjiM+PDIvjGNuPrd0+cmCNfx8XC3mZPao=";
   };
 
-  vendorHash = "sha256-kowvyn9fbPUeX8PBALALbbNQSDkk0u+B4crIi2AaLVs=";
+  vendorHash = "sha256-7gaXQJFZZ69BMR7jn37EcZcQrkP+StJ2z3iJSBdJXno=";
 
   commonMeta = {
     license = lib.licenses.mit;
@@ -40,7 +40,7 @@ buildGo127Module rec {
 
   npmDeps = fetchNpmDeps {
     inherit src;
-    hash = "sha256-7x78FhRa21lEa6Y0/zlM61DnpAG/1t+cORptyqWPJrA=";
+    hash = "sha256-GmPcs4n3NscQNVjaoBuJbnPtN1reimJcvafqj/MzbN8=";
   };
 
   nativeBuildInputs = [
