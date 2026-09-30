From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] pretix: 2026.8.0 -> 2026.8.0
Date: Wed, 30 Sep 2026 16:57:22 +0000
Message-ID: <568732.patch.ee734d6256d1@nixpkgs.nixlore.dev>
In-Reply-To: <568732@nixpkgs.nixlore.dev>
References: <568732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568732/commits/ee734d6256d1a192b1f939e14dd73c47f1a27021
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretix/pretix/compare/v2026.8.0...v2026.8.0
https://pretix.eu/about/en/blog/20260930-release-2026-8-0/
---
 pkgs/by-name/pr/pretix/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 7236a8150c30..75f87f9ffc0a 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -56,14 +56,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "pretix";
-  version = "2026.7.2";
+  version = "2026.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3qQE85O678Gkv3By3bCqwgHLIEi5oEAelS0erv/i2P4=";
+    hash = "sha256-6/9Q8IxLdKb7p3LJUe+blLhETE0tI7zLUFdgrphieGo=";
   };
 
   patches = [
@@ -93,7 +93,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-3sF6TmzDBu3UJASNaPL6zkJNRCHZIHzFTjJWmfkMeAo=";
+    hash = "sha256-iHtQrZLqjz9RbcIAhFrY+mrIe5pqzE9vCOH0u7cC4MU=";
   };
 
   nativeBuildInputs = [
@@ -260,6 +260,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     with pythonPackages;
     [
       libredirect.hook
+      pypdfium2
       pytestCheckHook
       pytest-xdist
       pytest-mock
