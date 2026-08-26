From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xssearch: 0.1.9 -> 0.2.0
Date: Wed, 26 Aug 2026 13:06:21 +0000
Message-ID: <556730.patch.9beef53fe5a4@nixpkgs.nixlore.dev>
In-Reply-To: <556730@nixpkgs.nixlore.dev>
References: <556730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556730/commits/9beef53fe5a4d76cb62542c19585d9c4b7e35baa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/affolter-engineering/xssearch/compare/0.1.9...0.2.0

Changelog: https://github.com/affolter-engineering/xssearch/releases/tag/0.2.0
---
 pkgs/by-name/xs/xssearch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xs/xssearch/package.nix b/pkgs/by-name/xs/xssearch/package.nix
index 2dd5ccbacf38..f5f2686fa8ff 100644
--- a/pkgs/by-name/xs/xssearch/package.nix
+++ b/pkgs/by-name/xs/xssearch/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xssearch";
-  version = "0.1.9";
+  version = "0.2.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "affolter-engineering";
     repo = "xssearch";
     tag = finalAttrs.version;
-    hash = "sha256-09knkYBnIjZsdAlczYIeqtn0XGAvCD+RF3o9sGSUorw=";
+    hash = "sha256-b0pS8iu6iIO1VwmHWp7yhZiP7ngbdrUz5PCz5NjHZTo=";
   };
 
-  cargoHash = "sha256-t+IcNrjHlVVKrYuLiRrlteT4jQLRiWUsj9RTTTflTiA=";
+  cargoHash = "sha256-uS4PJhBRUuvbRFafO7HSG7+b5cb8k0YDRWgy4Iz8JMU=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
