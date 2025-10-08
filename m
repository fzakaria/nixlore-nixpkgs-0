From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 99/99] zed-editor: 0.204.5 -> 0.206.7
Date: Wed, 08 Oct 2025 10:00:30 +0000
Message-ID: <449842.patch.d01a1df24d22@nixpkgs.nixlore.dev>
In-Reply-To: <449842@nixpkgs.nixlore.dev>
References: <449842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449842/commits/d01a1df24d22c9561fdf6d6c48948a10786b989d
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:

- https://github.com/zed-industries/zed/releases/tag/v0.206.7
- https://github.com/zed-industries/zed/releases/tag/v0.206.6
- https://github.com/zed-industries/zed/releases/tag/v0.205.9
- https://github.com/zed-industries/zed/releases/tag/v0.205.8
- https://github.com/zed-industries/zed/releases/tag/v0.205.6
- https://github.com/zed-industries/zed/releases/tag/v0.205.5
- https://github.com/zed-industries/zed/releases/tag/v0.205.4
---
 pkgs/by-name/ze/zed-editor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 29dc13b403bc..7cbc1d6cdffa 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -99,7 +99,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-editor";
-  version = "0.204.5";
+  version = "0.206.7";
 
   outputs = [
     "out"
@@ -112,7 +112,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zed-industries";
     repo = "zed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P3mD4jaoQA4zWHjWtrvRBG25lgmudbkuFLP+Cy6xaDg=";
+    hash = "sha256-dRofDAfg/s64pT+OlNbWs1fC9Rzow5WEkaCDmJ1s1kM=";
   };
 
   patches = [
@@ -143,7 +143,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --replace-fail '$CARGO_ABOUT_VERSION' '${cargo-about.version}'
     '';
 
-  cargoHash = "sha256-Mlcpcp9/+ZoUdQUYpYX33uxNoAE4gAFh0twGFxi4tNw=";
+  cargoHash = "sha256-kIiaGdqo70Ok5b4daVyOqa4If/47GDRvdFGZfaT0R5A=";
 
   nativeBuildInputs = [
     cmake
