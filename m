From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulncheck: 1.3.0 -> 1.4.0
Date: Wed, 02 Dec 2026 05:28:18 +0000
Message-ID: <596434.patch.0885d4335c97@nixpkgs.nixlore.dev>
In-Reply-To: <596434@nixpkgs.nixlore.dev>
References: <596434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596434/commits/0885d4335c973a80509dac396a7a7d4d8a56e87d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulncheck/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vu/vulncheck/package.nix b/pkgs/by-name/vu/vulncheck/package.nix
index 2cd4ce746614..76df02fe987b 100644
--- a/pkgs/by-name/vu/vulncheck/package.nix
+++ b/pkgs/by-name/vu/vulncheck/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "vulncheck";
-  version = "1.3.0";
+  version = "1.4.0";
 
   __structuredAttrs = true;
 
@@ -17,12 +17,12 @@ buildGoModule (finalAttrs: {
     owner = "vulncheck-oss";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Pi0NyfCK+v3XeiouV52ykylcEITAbO/eucsU5U46i0E=";
+    hash = "sha256-lZj6g+RJTs1aPYCFAjFPG/pREsBe9mnzUFTuQuKfjzs=";
   };
 
   subPackages = [ "cmd/vulncheck/" ];
 
-  vendorHash = "sha256-UkjaVXGa5BL2QJfBGcQOFLV3LgrmtfqtGw4yQkqvr4c=";
+  vendorHash = "sha256-kH0a2GN8+vuFO01y/hsl4xaMkUJfAmXDppwVRoCnxXA=";
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
