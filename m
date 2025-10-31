From: "dawnofmidnight" <dawnofmidnight@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vicinae: v0.15.5 -> v0.16.1
Date: Fri, 31 Oct 2025 23:40:47 +0000
Message-ID: <457390.patch.3afc17a9d4d3@nixpkgs.nixlore.dev>
In-Reply-To: <457390@nixpkgs.nixlore.dev>
References: <457390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457390/commits/3afc17a9d4d30813f8d35a563e76b6583e15106a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
- v0.15.6: https://github.com/vicinaehq/vicinae/releases/tag/v0.15.6
- v0.15.7: https://github.com/vicinaehq/vicinae/releases/tag/v0.15.7
- v0.16.0: https://github.com/vicinaehq/vicinae/releases/tag/v0.16.0
- v0.16.1: https://github.com/vicinaehq/vicinae/releases/tag/v0.16.1
---
 pkgs/by-name/vi/vicinae/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index 4d1821001131..ccdabb49d74e 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -20,23 +20,23 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
-  version = "0.15.5";
+  version = "0.16.1";
 
   src = fetchFromGitHub {
     owner = "vicinaehq";
     repo = "vicinae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3pKexTUWfohL/S/yWsVMShmtMlBFI9zsd7NFzySKG0w=";
+    hash = "sha256-PWfgR7wyQINl0Xy/AJAaaUo1WtrkznGcaL1aCACqI7U=";
   };
 
   apiDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/typescript/api";
-    hash = "sha256-dSHEzw15lSRRbldl9PljuWFf2htdG+HgSeKPAB88RBg=";
+    hash = "sha256-VrtxQG1wQGcRHbJWPPt6aS7x1hAHc4Z1+0l+cKv3YdI=";
   };
 
   extensionManagerDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/typescript/extension-manager";
-    hash = "sha256-TCT7uZRZn4rsLA/z2yLeK5Bt4DJPmdSC4zkmuCxTtc8=";
+    hash = "sha256-krDFHTG8irgVk4a79LMz148drLgy2oxEoHCKRpur1R4=";
   };
 
   cmakeFlags = lib.mapAttrsToList lib.cmakeFeature {
