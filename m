From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fend: 1.5.8 -> 1.5.9
Date: Wed, 28 Oct 2026 17:09:48 +0000
Message-ID: <580138.patch.f39b189230e8@nixpkgs.nixlore.dev>
In-Reply-To: <580138@nixpkgs.nixlore.dev>
References: <580138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580138/commits/f39b189230e843ff2e381472e160a2e774f11099
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fend/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fe/fend/package.nix b/pkgs/by-name/fe/fend/package.nix
index 57dcb17684ae..0ec32f02ec35 100644
--- a/pkgs/by-name/fe/fend/package.nix
+++ b/pkgs/by-name/fe/fend/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fend";
-  version = "1.5.8";
+  version = "1.5.9";
 
   src = fetchFromGitHub {
     owner = "printfn";
     repo = "fend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XIdz7s8DCmXSeFIC06C+/wLDyMBcqIrjDSQUAhxX72s=";
+    hash = "sha256-RYIgfe4uhD+Xm0vRt3I4oSPkYpO7/oHYqePVkANDUqw=";
   };
 
-  cargoHash = "sha256-mDsAZvnBGXhEl2Qbww2svPznl6k9b44zGdMkeejIWVU=";
+  cargoHash = "sha256-AISd8on8S58RmR8dpoYq0GJBwNsQAL8lW2MXv9NFqBk=";
 
   nativeBuildInputs = [
     pandoc
