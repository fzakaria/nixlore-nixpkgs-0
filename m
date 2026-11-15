From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] throne: 1.4.1 -> 1.4.2
Date: Sun, 15 Nov 2026 11:03:14 +0000
Message-ID: <588550.patch.ccae7123789f@nixpkgs.nixlore.dev>
In-Reply-To: <588550@nixpkgs.nixlore.dev>
References: <588550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588550/commits/ccae7123789f0241b0c8b520e74984693d8bf0aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/throne/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/throne/package.nix b/pkgs/by-name/th/throne/package.nix
index ee977b1a40cb..46be88a3e312 100644
--- a/pkgs/by-name/th/throne/package.nix
+++ b/pkgs/by-name/th/throne/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "throne";
-  version = "1.4.1";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
     owner = "throneproj";
     repo = "Throne";
     tag = finalAttrs.version;
-    hash = "sha256-lTTdYcQN73eCkzRfzBovL1YaiXWD2iUKTNKGzTMlEV8=";
+    hash = "sha256-zB4j+w6GwHaQGPtqXlrc8rryj7fFYsI8U33/F+tJWls=";
   };
 
   # NKR_ELEVATION_HINT contains spaces
@@ -120,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
     # the main package has no tests, checkPhase would only rebuild all deps without -trimpath
     doCheck = false;
 
-    vendorHash = "sha256-I6hcJl7KM5yquuE2YGrGDn6vaVH3kDRPeud6NpnlBbk=";
+    vendorHash = "sha256-SM4fRBxZQLmJXq2mVL2jlib65nlXn3kNW/o80WKdFIU=";
 
     nativeBuildInputs = [
       protobuf
