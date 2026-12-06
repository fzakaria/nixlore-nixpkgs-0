From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] pretix: 2026.9.3 -> 2026.10.0
Date: Sun, 06 Dec 2026 01:23:12 +0000
Message-ID: <598159.patch.82e1e04ce174@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/82e1e04ce17427809322a781c3fa3e3da74ad943
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pretix.eu/about/en/blog/20261130-release-2026-10-0/

(cherry picked from commit a3464bc1a4c17d58fae4abbba0808a3b84d3cb5a)
---
 pkgs/by-name/pr/pretix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 7d91b4d104c8..813fd6d9d275 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -41,14 +41,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "pretix";
-  version = "2026.9.3";
+  version = "2026.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2SJKD695fdhX8caMonId+YshfCnyJohxEPOAy2yRjqI=";
+    hash = "sha256-WT/t8J5mGSMlrxkxWnZXbJUApqGqbQyUnt/aPzsHcy4=";
   };
 
   patches = [
