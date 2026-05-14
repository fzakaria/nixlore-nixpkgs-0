From: "Nguyen Dinh Vu" <nguyendinhvu@msn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2026.5.6 -> 2026.5.11
Date: Thu, 14 May 2026 07:39:27 +0000
Message-ID: <520035.patch.91cabd286f8c@nixpkgs.nixlore.dev>
In-Reply-To: <520035@nixpkgs.nixlore.dev>
References: <520035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520035/commits/91cabd286f8c44d7b349af8117f7f0197d71f63c
X-GitHub-Login: vufly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jdx/mise/releases/tag/v2026.5.11
---
 pkgs/by-name/mi/mise/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 2eccaaef3030..8ed254af52c0 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -22,16 +22,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.5.6";
+  version = "2026.5.11";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ac7pK9LYwm//y4TVa1XtlIxJGkloItJxUcGOVCAxzPk=";
+    hash = "sha256-AgcigTrYdBze9mAxBG9YeSrKVV/NEoCHdK8QeyrOc08=";
   };
 
-  cargoHash = "sha256-ZvICWDUpemtsbz9rDqxlNWpRRzEfZEdefJsbXwL4A0E=";
+  cargoHash = "sha256-qdV7WiaBq+u28pkKi+3L7QMVBu1lDJmxGNGuSg4a0n0=";
 
   nativeBuildInputs = [
     installShellFiles
