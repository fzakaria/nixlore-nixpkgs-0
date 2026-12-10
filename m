From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] versitygw: 1.11.0 -> 1.12.0
Date: Thu, 10 Dec 2026 16:40:27 +0000
Message-ID: <600413.patch.d6bd5572b418@nixpkgs.nixlore.dev>
In-Reply-To: <600413@nixpkgs.nixlore.dev>
References: <600413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600413/commits/d6bd5572b41854660a46f1c8571b66e63e52eeff
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/versity/versitygw/compare/v1.11.0...v1.12.0

Changelog: https://github.com/versity/versitygw/releases/tag/v1.12.0
---
 pkgs/by-name/ve/versitygw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
index f34f2398d6af..dc36c462db79 100644
--- a/pkgs/by-name/ve/versitygw/package.nix
+++ b/pkgs/by-name/ve/versitygw/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "versitygw";
-  version = "1.11.0";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "versity";
     repo = "versitygw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s6AMOQzPOGvBCtkqi24s3iqhHmO36yLlFaCnqyoNj24=";
+    hash = "sha256-q0Wb0UMO9NiqKw8rwV9omDJ9zE3/IYrKUvZ+Wgly89E=";
   };
 
-  vendorHash = "sha256-Lknd6Bp5ESJQoPjZbPqn+NpgUheEroMIq6uXVP3GXhM=";
+  vendorHash = "sha256-8V+8MKvV5KXFBUYSd7ZvRcTnRA/VO0zIyryXZkYe8VU=";
 
   excludedPackages = [
     # depends on cgo/cuda
