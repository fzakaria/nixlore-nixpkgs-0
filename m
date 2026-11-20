From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix: 2026.9.2 -> 2026.9.3
Date: Fri, 20 Nov 2026 22:28:24 +0000
Message-ID: <591043.patch.dc524e0409c7@nixpkgs.nixlore.dev>
In-Reply-To: <591043@nixpkgs.nixlore.dev>
References: <591043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591043/commits/dc524e0409c7f17cf4dcfc93c4cc8842f2ae994a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pretix.eu/about/en/blog/20261120-release-2026-9-3-adyen/
https://github.com/pretix/pretix/compare/v2026.9.2...v2026.9.3

Fixes:
CVE-2026-131163, CVE-2026-131164, CVE-2026-131165, CVE-2026-131166,
CVE-2026-131167, CVE-2026-131168, CVE-2026-131169, CVE-2026-131170
---
 pkgs/by-name/pr/pretix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 3fd152355264..7d91b4d104c8 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -41,14 +41,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "pretix";
-  version = "2026.9.2";
+  version = "2026.9.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RrQw3gulU2kX7RogihQ/FjMb9fiQAvdSNcp8914HIZY=";
+    hash = "sha256-2SJKD695fdhX8caMonId+YshfCnyJohxEPOAy2yRjqI=";
   };
 
   patches = [
