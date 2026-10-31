From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_reproxy:_1.7.2_=E2=86=92_1.7.5?=
Date: Sat, 31 Oct 2026 14:10:34 +0000
Message-ID: <581419.patch.165ec930b805@nixpkgs.nixlore.dev>
In-Reply-To: <581419@nixpkgs.nixlore.dev>
References: <581419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581419/commits/165ec930b80584843e28bbcba9b840176acd389c
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reproxy/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/reproxy/package.nix b/pkgs/by-name/re/reproxy/package.nix
index 60830f07f257..46dd04618e4a 100644
--- a/pkgs/by-name/re/reproxy/package.nix
+++ b/pkgs/by-name/re/reproxy/package.nix
@@ -1,14 +1,14 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   versionCheckHook,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "reproxy";
-  version = "1.7.2";
+  version = "1.7.5";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "umputun";
     repo = "reproxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GIvOiszOrdUCOWT6QZT7Dak5x0B84gaJtf9K/7CwxIo=";
+    hash = "sha256-g8oV8taxmnL9Pkx9Pq6+aJA2z22CDNa7rRdpbWOvU1c=";
   };
 
   vendorHash = null;
@@ -46,7 +46,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Simple edge server / reverse proxy";
     homepage = "https://reproxy.io/";
-    changelog = "https://github.com/umputun/reproxy/releases/tag/${finalAttrs.src.rev}";
+    changelog = "https://github.com/umputun/reproxy/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sikmir ];
     mainProgram = "reproxy";
