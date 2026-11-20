From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlsx: 1.4.5 -> 1.5.0
Date: Fri, 20 Nov 2026 12:53:21 +0000
Message-ID: <590845.patch.4f3ddc4ced07@nixpkgs.nixlore.dev>
In-Reply-To: <590845@nixpkgs.nixlore.dev>
References: <590845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590845/commits/4f3ddc4ced070d6e70f23548cac5fa0328003f42
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/projectdiscovery/tlsx/compare/v1.4.5...v1.5.0

Changelog: https://github.com/projectdiscovery/tlsx/releases/tag/v1.5.0
---
 pkgs/by-name/tl/tlsx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tl/tlsx/package.nix b/pkgs/by-name/tl/tlsx/package.nix
index 3e4446a3c4df..d8bca927063b 100644
--- a/pkgs/by-name/tl/tlsx/package.nix
+++ b/pkgs/by-name/tl/tlsx/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "tlsx";
-  version = "1.4.5";
+  version = "1.5.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "projectdiscovery";
     repo = "tlsx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-clKmXZxfP5xZZUNFZ+N/Y+cQnhe1wJC+QIlkrJ+L5KY=";
+    hash = "sha256-kTSgWRmnbYbOOZaXizIINYIw65fWmtHq99VzRTHHV/0=";
   };
 
-  vendorHash = "sha256-kzzQx5+A/TZ8wBex01nuhJx9gkE2Ef9EOkkqlBEBNzc=";
+  vendorHash = "sha256-DiSKAGzxRM1qcIj1UTlptE1vfWKIMtzRH71aTVwCio8=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
