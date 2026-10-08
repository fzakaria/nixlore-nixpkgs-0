From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] esphome-device-builder: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:00 +0000
Message-ID: <571869.patch.e62d506c9e60@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/e62d506c9e60a3078c5a80481a25c87e02b81766
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esphome-device-builder/frontend.nix | 2 --
 pkgs/by-name/es/esphome-device-builder/package.nix  | 2 --
 2 files changed, 4 deletions(-)

diff --git a/pkgs/by-name/es/esphome-device-builder/frontend.nix b/pkgs/by-name/es/esphome-device-builder/frontend.nix
index 4cb5b98d240d..f4a79c89c179 100644
--- a/pkgs/by-name/es/esphome-device-builder/frontend.nix
+++ b/pkgs/by-name/es/esphome-device-builder/frontend.nix
@@ -17,8 +17,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.1.329";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "device-builder-frontend";
diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
index 2921b4a2ab5d..eada14e2fa04 100644
--- a/pkgs/by-name/es/esphome-device-builder/package.nix
+++ b/pkgs/by-name/es/esphome-device-builder/package.nix
@@ -43,8 +43,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     hash = "sha256-G2zY0ilXCAFiSkQvaSN7rdlSBH8WkjKXkkDQqvTfvI0=";
   };
 
-  __structuredAttrs = true;
-
   nativeBuildInputs = with pythonPackages; [
     pyprojectVersionPatchHook
   ];
