From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] titus: 1.2.9 -> 1.3.1
Date: Fri, 04 Dec 2026 09:00:34 +0000
Message-ID: <597423.patch.34b4b9bd9300@nixpkgs.nixlore.dev>
In-Reply-To: <597423@nixpkgs.nixlore.dev>
References: <597423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597423/commits/34b4b9bd9300e831472cab17a536dde9ac0f7830
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/titus/compare/v1.2.9...v1.3.1

Changelog: https://github.com/praetorian-inc/titus/releases/tag/v1.3.1
---
 pkgs/by-name/ti/titus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/titus/package.nix b/pkgs/by-name/ti/titus/package.nix
index caa917ff7cfb..a873307be82f 100644
--- a/pkgs/by-name/ti/titus/package.nix
+++ b/pkgs/by-name/ti/titus/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "titus";
-  version = "1.2.9";
+  version = "1.3.1";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "praetorian-inc";
     repo = "titus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z8flufvaUI+eA9PpYJihE3afZX1ZmvcnV9LORWVeNHc=";
+    hash = "sha256-FwGTjXq5VGBCdOOuY4GQK/IC348zSzrVf/LyM60IgK0=";
   };
 
-  vendorHash = "sha256-1kJeOd9laPbGBQP4hDKg5t4rVy0NqUG4QZj9LupV7+c=";
+  vendorHash = "sha256-CSJSOjBR6cZf2/ZczkFZDO8v3mO4AMArRasJLTt1yTM=";
 
   ldflags = [
     "-s"
