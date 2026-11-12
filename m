From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picard: 3.0.4 -> 3.0.5
Date: Thu, 12 Nov 2026 19:37:07 +0000
Message-ID: <587333.patch.eb8d8e65862b@nixpkgs.nixlore.dev>
In-Reply-To: <587333@nixpkgs.nixlore.dev>
References: <587333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587333/commits/eb8d8e65862b9b47e424f645f90965783369f07e
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/metabrainz/picard/releases/tag/release-3.0.5
Diff: https://github.com/metabrainz/picard/compare/release-3.0.4...release-3.0.5
---
 pkgs/by-name/pi/picard/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index a55d47cce17c..4e21a9e7934e 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -17,14 +17,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "picard";
-  version = "3.0.4";
+  version = "3.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "metabrainz";
     repo = "picard";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-4i7JjUfO7eyVwrRHs3SMKwl66LjGzVWYQEAPnFNoMJ8=";
+    hash = "sha256-xkDQU788dcTkN6/54AI8UXNDnN+RkX4F8PlbDTlck6k=";
   };
 
   nativeBuildInputs = [
