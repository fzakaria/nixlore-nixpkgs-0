From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espflash: 4.6.0 -> 4.7.0
Date: Fri, 30 Oct 2026 13:48:05 +0000
Message-ID: <580990.patch.0a4a388fcf2a@nixpkgs.nixlore.dev>
In-Reply-To: <580990@nixpkgs.nixlore.dev>
References: <580990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580990/commits/0a4a388fcf2a6c6ba0c7e2f0581f00eb206725c8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/esp-rs/espflash/releases/tag/v4.7.0
---
 pkgs/by-name/es/espflash/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/es/espflash/package.nix b/pkgs/by-name/es/espflash/package.nix
index 40ef593f7b3d..8b6d641e43ee 100644
--- a/pkgs/by-name/es/espflash/package.nix
+++ b/pkgs/by-name/es/espflash/package.nix
@@ -11,13 +11,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "espflash";
-  version = "4.6.0";
+  version = "4.7.0";
 
   src = fetchFromGitHub {
     owner = "esp-rs";
     repo = "espflash";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qAIpco5UOH5DT/OkaEXZNBEErPbPt8hTtudDLXvhNEU=";
+    hash = "sha256-xGFsrmAK1NXMsYf+oSk6OLYFKcCUQd1CtvFCJrgGk8Q=";
   };
 
   nativeBuildInputs = [
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ openssl ];
 
-  cargoHash = "sha256-1fyNa1/4Abf1gRizQWgleAywCqU38uAqGJYs3CDt21k=";
+  cargoHash = "sha256-ArwTVqUEOIztbohfTcrRm1y+4HrZFbe9jMYETRGSSjQ=";
 
   cargoBuildFlags = [
     "--exclude=xtask"
