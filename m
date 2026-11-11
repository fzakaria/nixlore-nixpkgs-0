From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbvfiod: 0.3.0 -> 0.4.0
Date: Wed, 11 Nov 2026 08:49:28 +0000
Message-ID: <586622.patch.e1e410e9aae3@nixpkgs.nixlore.dev>
In-Reply-To: <586622@nixpkgs.nixlore.dev>
References: <586622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586622/commits/e1e410e9aae3dce18c2ff2c4233bf487f36a460d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41d86639521685c193355a0525040418558b01cf)
---
 pkgs/by-name/us/usbvfiod/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/us/usbvfiod/package.nix b/pkgs/by-name/us/usbvfiod/package.nix
index 706b04da98aa..569ffe5f8ec3 100644
--- a/pkgs/by-name/us/usbvfiod/package.nix
+++ b/pkgs/by-name/us/usbvfiod/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "usbvfiod";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "cyberus-technology";
     repo = "usbvfiod";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-gYKWmUaB7c5netQjR7qHKuBq82X3J+o4gQCsB/3cq50=";
+    hash = "sha256-9/znBMDA0yLJVBnttgol9SCi6pzvbtEB9VmF5RGlYik=";
   };
 
-  cargoHash = "sha256-B4iyADjXjX7VdGaTIdCKUalwJt6vMVnqqUCyLsu5wUI=";
+  cargoHash = "sha256-lVHW70s8f3NYuKcyu8CQbGe+P7B3qETrv7mTxrp4o2Q=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
