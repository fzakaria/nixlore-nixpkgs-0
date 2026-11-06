From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldeep: 2.0.3 -> 2.0.4
Date: Fri, 06 Nov 2026 08:13:17 +0000
Message-ID: <583913.patch.2817c95f9631@nixpkgs.nixlore.dev>
In-Reply-To: <583913@nixpkgs.nixlore.dev>
References: <583913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583913/commits/2817c95f96314c3b9d23fa5cfafd27e37139aa71
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/franc-pentest/ldeep/compare/2.0.3...2.0.4

Changelog: https://github.com/franc-pentest/ldeep/releases/tag/2.0.4
---
 pkgs/by-name/ld/ldeep/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ld/ldeep/package.nix b/pkgs/by-name/ld/ldeep/package.nix
index 6bbf8ddfcfd3..6d2bb157ea6f 100644
--- a/pkgs/by-name/ld/ldeep/package.nix
+++ b/pkgs/by-name/ld/ldeep/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "ldeep";
-  version = "2.0.3";
+  version = "2.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "franc-pentest";
     repo = "ldeep";
     tag = finalAttrs.version;
-    hash = "sha256-VTgH/Wgk+0GY+jwZPEdMroQwKzliUjEzhrYU82lyOu0=";
+    hash = "sha256-GT9HVIQejzWdDtd/7oMRzx/BLWX2flCNP1LVWyd6kKo=";
   };
 
   pythonRelaxDeps = [
