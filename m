From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arduino-cli: 1.5.1 -> 1.6.0
Date: Mon, 16 Nov 2026 16:20:24 +0000
Message-ID: <589081.patch.7abae0e40898@nixpkgs.nixlore.dev>
In-Reply-To: <589081@nixpkgs.nixlore.dev>
References: <589081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589081/commits/7abae0e40898f20fa6ca75feeea3b0e0eafc8eeb
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arduino-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arduino-cli/package.nix b/pkgs/by-name/ar/arduino-cli/package.nix
index ab97c501adbe..168d0aeebafd 100644
--- a/pkgs/by-name/ar/arduino-cli/package.nix
+++ b/pkgs/by-name/ar/arduino-cli/package.nix
@@ -15,13 +15,13 @@ let
 
   pkg = buildGoModule (finalAttrs: {
     pname = "arduino-cli";
-    version = "1.5.1";
+    version = "1.6.0";
 
     src = fetchFromGitHub {
       owner = "arduino";
       repo = "arduino-cli";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-MZX6ERZwmfiJMqx6mQ0qAfv1dbXunTYHRbdzyoinOJY=";
+      hash = "sha256-l7fVMI3eLWKLENKmg/2rVZboMKpOaDbuv+CQzvfsyBY=";
     };
 
     nativeBuildInputs = [
@@ -34,7 +34,7 @@ let
 
     subPackages = [ "." ];
 
-    vendorHash = "sha256-j5SpZnBWcC8K8lHgc5HOCbGD3DdHr9tVtEhXWTCCogk=";
+    vendorHash = "sha256-JoF5ghe1MfEEdDdgmXm45S7qm2Z6P0IhkY83wzbVSTs=";
 
     postPatch =
       let
