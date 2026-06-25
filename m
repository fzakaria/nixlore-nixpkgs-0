From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pretix: 2026.4.3 -> 2026.4.4
Date: Thu, 25 Jun 2026 19:34:40 +0000
Message-ID: <535371.patch.71dfe187906e@nixpkgs.nixlore.dev>
In-Reply-To: <535371@nixpkgs.nixlore.dev>
References: <535371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535371/commits/71dfe187906e8f1b529ce51ccf61fbdc0198fe27
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pretix.eu/about/en/blog/20260625-release-2026-5-2/
https://github.com/pretix/pretix/compare/v2026.4.3...v2026.4.4

Fixes: CVE-2026-57532, CVE-2026-57533, CVE-2026-57535, CVE-2026-13225
---
 pkgs/by-name/pr/pretix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index e1d16cae94db..103f13593b2a 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -51,13 +51,13 @@ let
   };
 
   pname = "pretix";
-  version = "2026.4.3";
+  version = "2026.4.4";
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix";
     tag = "v${version}";
-    hash = "sha256-fzM6WlqXH+ehPxHsvzNeM21Vupj0GBYXhFL0tpBp1uY=";
+    hash = "sha256-aDOI2XZF0n653ZgTtgEOb+JL/R0zDsdHOFvBsQdbwRw=";
   };
 
   npmDeps = buildNpmPackage {
