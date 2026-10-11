From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] unpackerr: 0.15.2 -> 0.16.1
Date: Sun, 11 Oct 2026 07:20:51 +0000
Message-ID: <572725.patch.8eb7452cef9a@nixpkgs.nixlore.dev>
In-Reply-To: <572725@nixpkgs.nixlore.dev>
References: <572725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572725/commits/8eb7452cef9a263b8add32a5d99768aa153a7d29
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unpackerr/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/un/unpackerr/package.nix b/pkgs/by-name/un/unpackerr/package.nix
index c65f59c1d87b..ade69a20fb19 100644
--- a/pkgs/by-name/un/unpackerr/package.nix
+++ b/pkgs/by-name/un/unpackerr/package.nix
@@ -1,24 +1,24 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   nixosTests,
   nix-update-script,
   versionCheckHook,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "unpackerr";
-  version = "0.15.2";
+  version = "0.16.1";
 
   src = fetchFromGitHub {
     owner = "Unpackerr";
     repo = "unpackerr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-npq0CXsaWaFa6RazQXRKVaqTyK87VhzaF/hd/d952Po=";
+    hash = "sha256-eztw5oRM2XWPg0RbJ1GDR+/7r6/10KXpNGj5ijxZzsE=";
   };
 
-  vendorHash = "sha256-v0ml1dTIhf79mhlyTrPNhIfg1Yhao27eP0pnI95OvaU=";
+  vendorHash = "sha256-qrBqpsmej/voXLmD9uOd2UJ2EZMEybrIWMFVg4pUcLQ=";
 
   excludedPackages = [ "init/config" ];
 
