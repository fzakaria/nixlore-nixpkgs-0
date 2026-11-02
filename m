From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdncheck: 1.3.3 -> 1.4.0
Date: Mon, 02 Nov 2026 12:04:48 +0000
Message-ID: <582207.patch.67376e0c62a1@nixpkgs.nixlore.dev>
In-Reply-To: <582207@nixpkgs.nixlore.dev>
References: <582207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582207/commits/67376e0c62a158f10935f2de1bcaf486304e16e8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/projectdiscovery/cdncheck/compare/v1.3.3...v1.4.0

Changelog: https://github.com/projectdiscovery/cdncheck/releases/tag/v1.4.0
---
 pkgs/by-name/cd/cdncheck/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cd/cdncheck/package.nix b/pkgs/by-name/cd/cdncheck/package.nix
index e35772ca9c26..5044f8966b9a 100644
--- a/pkgs/by-name/cd/cdncheck/package.nix
+++ b/pkgs/by-name/cd/cdncheck/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "cdncheck";
-  version = "1.3.3";
+  version = "1.4.0";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "projectdiscovery";
     repo = "cdncheck";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k0sa2ti0fkm2tUPAaZ3cbpW8OHaUkBz635zCts0sX8I=";
+    hash = "sha256-MgqyBgDBXn7NIBC4axtEKMHWvzBnuY5DSg3jAyNGEyg=";
   };
 
   vendorHash = "sha256-Om5hTkWXyMrnzTcyZqS6YSYZv23mOh7pC7NL1iw18Tw=";
