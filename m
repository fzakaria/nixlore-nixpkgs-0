From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_tootik:_0.24.1_=E2=86=92_0.25.5?=
Date: Fri, 30 Oct 2026 16:13:32 +0000
Message-ID: <581039.patch.bfa5ecfd5ec6@nixpkgs.nixlore.dev>
In-Reply-To: <581039@nixpkgs.nixlore.dev>
References: <581039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581039/commits/bfa5ecfd5ec64b9e074a4eca96e096527bcd605c
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tootik/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/to/tootik/package.nix b/pkgs/by-name/to/tootik/package.nix
index e69a2aba90fc..46196000a30a 100644
--- a/pkgs/by-name/to/tootik/package.nix
+++ b/pkgs/by-name/to/tootik/package.nix
@@ -1,26 +1,26 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   openssl,
   versionCheckHook,
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "tootik";
-  version = "0.24.1";
+  version = "0.25.5";
 
   src = fetchFromGitHub {
     owner = "dimkr";
     repo = "tootik";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WNvoY1SHjhH6nUz3L6GZ+yS+XHmcurjl7LahKtR44d8=";
+    hash = "sha256-E7ipyOQ1ouEH7N4JTCJgj6vrHm6Ufb4lYdWCBYPHPOE=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-oNyN/az26DNYIfFvOE8zjIYqOCvo5ifndhgq1hwbHvM=";
+  vendorHash = "sha256-imFOJ5IBf0WGLEl+g+F9DmAz6Mmdws9sEETSsvjissw=";
 
   subPackages = [ "cmd/tootik" ];
 
