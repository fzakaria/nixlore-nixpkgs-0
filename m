From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] dux-greeter: 2.0.0 -> 2.1.0
Date: Wed, 04 Nov 2026 08:24:55 +0000
Message-ID: <583093.patch.5eed31c5ef6c@nixpkgs.nixlore.dev>
In-Reply-To: <583093@nixpkgs.nixlore.dev>
References: <583093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583093/commits/5eed31c5ef6c0bf2feecbbd0bb312c296ec18d1b
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-greeter/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/du/dux-greeter/package.nix b/pkgs/by-name/du/dux-greeter/package.nix
index dba98f39be43..95fc1d90e049 100644
--- a/pkgs/by-name/du/dux-greeter/package.nix
+++ b/pkgs/by-name/du/dux-greeter/package.nix
@@ -1,14 +1,14 @@
 {
   lib,
   stdenvNoCC,
-  buildGo127Module,
+  buildGoLatestModule,
   fetchFromGitHub,
   installShellFiles,
   nix-update-script,
 }:
-buildGo127Module (finalAttrs: {
+buildGoLatestModule (finalAttrs: {
   pname = "dux-greeter";
-  version = "2.0.0";
+  version = "2.1.0";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGo127Module (finalAttrs: {
     owner = "duxlabs-dev";
     repo = "dux-greeter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iUEGxdMLPMrS9sHP0LEWRc5DzyUGZquP+Ds0Eyc1Ibc=";
+    hash = "sha256-PFaB7HT5qL4Q9kaX43DlTeiYCwaVI2HrKvYFksPUHS0=";
     fetchSubmodules = true;
   };
 
