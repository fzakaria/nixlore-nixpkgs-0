From: "ErmitaVulpe" <emily.wilczek@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surge-downloader: 0.12.4 -> 0.13.0
Date: Sun, 29 Nov 2026 21:50:31 +0000
Message-ID: <595245.patch.ca1ec155769e@nixpkgs.nixlore.dev>
In-Reply-To: <595245@nixpkgs.nixlore.dev>
References: <595245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595245/commits/ca1ec155769ef036d384026ebe9edc83610799fa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d7e8c4687ead37e8b10fe41aac8e9b526b539297)
---
 pkgs/by-name/su/surge-downloader/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/surge-downloader/package.nix b/pkgs/by-name/su/surge-downloader/package.nix
index 1e125632edac..54d57e6a933a 100644
--- a/pkgs/by-name/su/surge-downloader/package.nix
+++ b/pkgs/by-name/su/surge-downloader/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "surge-downloader";
-  version = "0.12.4";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "SurgeDM";
     repo = "Surge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/i6MBfi0Btl32Wz3iVU9QjTf7Y3xOodiXJ6Ix/dcCQU=";
+    hash = "sha256-CoAkTKhnQXiq4x4xYajgx3dTw9/dxOzwBgRMXlOBv54=";
   };
 
-  vendorHash = "sha256-+L0Pq4+d5rgVsoV17991TWkloEFg7ohde6UCpl0NBlY=";
+  vendorHash = "sha256-STf2NB5HkWBmTwJSotuWgvQY3zS8vAE0qRRjO/haTsg=";
 
   subPackages = [ "." ];
 
@@ -45,6 +45,7 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __darwinAllowLocalNetworking = true;
   __structuredAttrs = true;
 
   meta = {
