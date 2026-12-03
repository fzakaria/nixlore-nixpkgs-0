From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotenberg: 9.11.0 -> 9.11.1
Date: Thu, 03 Dec 2026 01:23:39 +0000
Message-ID: <596877.patch.88e86398cd11@nixpkgs.nixlore.dev>
In-Reply-To: <596877@nixpkgs.nixlore.dev>
References: <596877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596877/commits/88e86398cd11fa762078609db4d44b810dc7416c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4dedaaa37a17b5125b0e8cbbad970baf4af565b0)
---
 pkgs/by-name/go/gotenberg/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
index a301e6d9251e..ab274f41f651 100644
--- a/pkgs/by-name/go/gotenberg/package.nix
+++ b/pkgs/by-name/go/gotenberg/package.nix
@@ -17,13 +17,13 @@ let
 
   lok = buildGoModule (finalAttrs: {
     pname = "lok";
-    version = "0.0.8";
+    version = "0.0.9";
 
     src = fetchFromGitHub {
       owner = "gotenberg";
       repo = "lok";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-a4sn9W40ZCgbinovEKH/zKjw3AwbvXdR45FUxAu+Bwc=";
+      hash = "sha256-mVXBJEaF2oudK0l+9eKKk/1jkXw2CP1B62ye3EOJ3C4=";
     };
 
     patches = [ ./lok-script-xlb-writable.patch ];
@@ -44,7 +44,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gotenberg";
-  version = "9.11.0";
+  version = "9.11.1";
 
   outputs = [
     "out"
@@ -55,7 +55,7 @@ buildGoModule (finalAttrs: {
     owner = "gotenberg";
     repo = "gotenberg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+b+2peOhkS7pwfG5ZSXI/qUdvmBAQewtJqpYYFpPPcY=";
+    hash = "sha256-H3mQHTSSGQPKXO3eFtxrCtjVn3WiqH21oXCJIjYDr8Q=";
   };
 
   vendorHash = "sha256-b1fDgU89ab5RXRsbu5gDJCXEcbri3VTa+91PDcYWfz4=";
