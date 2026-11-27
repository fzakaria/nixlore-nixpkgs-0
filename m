From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inputplumber: 0.84.0 -> 0.85.0
Date: Fri, 27 Nov 2026 01:40:32 +0000
Message-ID: <593937.patch.9a4cf96e425f@nixpkgs.nixlore.dev>
In-Reply-To: <593937@nixpkgs.nixlore.dev>
References: <593937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593937/commits/9a4cf96e425f750af2c6e40f965377814563e1b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inputplumber/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inputplumber/package.nix b/pkgs/by-name/in/inputplumber/package.nix
index 72b64089f750..a9026ecccdd5 100644
--- a/pkgs/by-name/in/inputplumber/package.nix
+++ b/pkgs/by-name/in/inputplumber/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "inputplumber";
-  version = "0.84.0";
+  version = "0.85.0";
 
   src = fetchFromGitHub {
     owner = "ShadowBlip";
     repo = "InputPlumber";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x2bu2mJaavo4Bj09HKk9X93LdrtYAaGE0WHg5DPlD6I=";
+    hash = "sha256-dEw7i8riihqUWiB46ywa33m+BI2wSX8Ornl+6nxru8Y=";
   };
 
-  cargoHash = "sha256-maTaRPpPZtPcwsNRxLmkWria7Up7IxP0wvZxgBSdOtU=";
+  cargoHash = "sha256-N2LTTqux78FainGZ+02ZDKNWNpIXmyv55TMhnTU7iPM=";
 
   nativeBuildInputs = [
     pkg-config
