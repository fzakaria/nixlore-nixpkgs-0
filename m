From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] azurehound: 3.1.1 -> 3.1.3
Date: Sun, 25 Oct 2026 18:03:21 +0000
Message-ID: <578926.patch.2e783d0bd7a3@nixpkgs.nixlore.dev>
In-Reply-To: <578926@nixpkgs.nixlore.dev>
References: <578926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578926/commits/2e783d0bd7a3b2a02d5babf662cc9b2f49577cf4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SpecterOps/AzureHound/releases/tag/v3.1.3
---
 pkgs/by-name/az/azurehound/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/az/azurehound/package.nix b/pkgs/by-name/az/azurehound/package.nix
index 2149b9431d2e..fd08734e961d 100644
--- a/pkgs/by-name/az/azurehound/package.nix
+++ b/pkgs/by-name/az/azurehound/package.nix
@@ -1,23 +1,23 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   versionCheckHook,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "azurehound";
-  version = "3.1.1";
+  version = "3.1.3";
 
   src = fetchFromGitHub {
     owner = "SpecterOps";
     repo = "AzureHound";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zjuwz9DNqRLcFe0bnm7LIfdqkO5GxzyZvM2RAL3qRks=";
+    hash = "sha256-ny+yShWpL2OvZ5m1uehQADwj1oKPAt+/fefsztiaNVs=";
   };
 
-  vendorHash = "sha256-/5gVm4OAI94bg1QymXbN7O3r418y2F/pUgeZnz3UEbo=";
+  vendorHash = "sha256-buRaFYHQwaqVRig+94rLJ0rCSDV2ohb9HNUPxyIIq1g=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
