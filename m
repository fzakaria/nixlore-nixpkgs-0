From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorcraft: 0.24.1 -> 0.25.1
Date: Tue, 01 Dec 2026 08:19:05 +0000
Message-ID: <596005.patch.345e840b5ad3@nixpkgs.nixlore.dev>
In-Reply-To: <596005@nixpkgs.nixlore.dev>
References: <596005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596005/commits/345e840b5ad31b8db550cc4d56738f8f6090bc36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/vectorcraft/package.nix b/pkgs/by-name/ve/vectorcraft/package.nix
index fdf07b54a309..8d91160d18c2 100644
--- a/pkgs/by-name/ve/vectorcraft/package.nix
+++ b/pkgs/by-name/ve/vectorcraft/package.nix
@@ -35,7 +35,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vectorcraft";
-  version = "0.24.1";
+  version = "0.25.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -44,10 +44,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "vectorcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d6euwjY0zs+JW7hM2Sqgsb+nHoLps7JhmDCGo24elHc=";
+    hash = "sha256-Vv6DQ9sTsjU/U0a1eGi/utv/A/EWh/NqFJkBaj5Kjy0=";
   };
 
-  cargoHash = "sha256-K5Pm4G+8alH0mtyu6kyWP7/wc+OPmI1JBp15wvBKsb0=";
+  cargoHash = "sha256-nUSotCsISjmmqETcFMBTMiELymQA4ZR/06iSUKi30Zw=";
 
   cargoBuildFlags = [
     "--package=vectorcraft"
