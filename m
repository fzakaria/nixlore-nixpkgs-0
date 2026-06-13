From: =?utf-8?q?Moritz_B=C3=B6hme?= <git-207b3e3a@moritz.place>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] konsave: 2.2.0 -> 2.3.0
Date: Sat, 13 Jun 2026 09:26:24 +0000
Message-ID: <531300.patch.e24cd3d2a17b@nixpkgs.nixlore.dev>
In-Reply-To: <531300@nixpkgs.nixlore.dev>
References: <531300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531300/commits/e24cd3d2a17b950e4a686d0cbca4ea2c2151bf48
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/konsave/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/konsave/package.nix b/pkgs/by-name/ko/konsave/package.nix
index bca1a13f07c6..feb4e7f9b7ba 100644
--- a/pkgs/by-name/ko/konsave/package.nix
+++ b/pkgs/by-name/ko/konsave/package.nix
@@ -6,13 +6,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "konsave";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
-    pname = "Konsave";
-    hash = "sha256-tWarqT2jFgCuSsa2NwMHRaR3/wj0khiRHidvRNMwM8M=";
+    pname = "konsave";
+    hash = "sha256-Qe+RZIsgbqvFqWhUkfACbYvHtXQcp6yK+XrvqgXnlTc=";
   };
 
   build-system = with python3Packages; [
