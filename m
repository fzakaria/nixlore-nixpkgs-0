From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonobuoy: 0.57.4 -> 0.57.5
Date: Wed, 08 Jul 2026 13:56:29 +0000
Message-ID: <539620.patch.4b7f4204657b@nixpkgs.nixlore.dev>
In-Reply-To: <539620@nixpkgs.nixlore.dev>
References: <539620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539620/commits/4b7f4204657b3805923fdc239c9fb085c7e34b66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonobuoy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/sonobuoy/package.nix b/pkgs/by-name/so/sonobuoy/package.nix
index eef437621b2e..906b208f42de 100644
--- a/pkgs/by-name/so/sonobuoy/package.nix
+++ b/pkgs/by-name/so/sonobuoy/package.nix
@@ -9,11 +9,11 @@
 # SHA of ${finalAttrs.version} for the tool's help output. Unfortunately this is needed in build flags.
 # The update script can update this automatically, the comment is used to find the line.
 let
-  rev = "09b10f4ef2c32b3ee04ec59821ccae492e1e140d"; # update-commit-sha
+  rev = "310c51d9874a4d10d021ec8a19f8b42292ec0bfc"; # update-commit-sha
 in
 buildGoModule (finalAttrs: {
   pname = "sonobuoy";
-  version = "0.57.4"; # Do not forget to update `rev` above
+  version = "0.57.5"; # Do not forget to update `rev` above
 
   ldflags =
     let
@@ -30,10 +30,10 @@ buildGoModule (finalAttrs: {
     owner = "vmware-tanzu";
     repo = "sonobuoy";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-LFYn7Ym1RS8/Uysm6I2HbVD48fu542TsHdqybzvLgrw=";
+    hash = "sha256-yd2a4FeWpONn/SQ1UEVN6f1RwgOT4Sbs6rSYDAuTqCU=";
   };
 
-  vendorHash = "sha256-0PELYc2CK8FCDUvQomY6AkYd7VmhmTai64ITbpudMc4=";
+  vendorHash = "sha256-saReHf6oYu1IydP0qNEuFCtrqHDsHoHlPJpo9kSIEiQ=";
 
   subPackages = [ "." ];
 
