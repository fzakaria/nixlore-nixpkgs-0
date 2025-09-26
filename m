From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] morphosis: 48.2 -> 50.0
Date: Fri, 26 Sep 2025 21:23:05 +0000
Message-ID: <446451.patch.7e50942e49d1@nixpkgs.nixlore.dev>
In-Reply-To: <446451@nixpkgs.nixlore.dev>
References: <446451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446451/commits/7e50942e49d150b94e2db943d8172385c5620e9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/morphosis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/morphosis/package.nix b/pkgs/by-name/mo/morphosis/package.nix
index 0a2c1bff3b30..76cf868e55dd 100644
--- a/pkgs/by-name/mo/morphosis/package.nix
+++ b/pkgs/by-name/mo/morphosis/package.nix
@@ -20,7 +20,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "morphosis";
-  version = "48.2";
+  version = "50.0";
   pyproject = false;
 
   src = fetchFromGitLab {
@@ -28,7 +28,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "World";
     repo = "morphosis";
     tag = finalAttrs.version;
-    hash = "sha256-wDEhXIt1iup7QxKsmWUjQZGTEZhOuNjpLqzpqs+TPHo=";
+    hash = "sha256-uxKjXG2JPfqHL4GhIXVm0Nt7olkHAdsOsgE1e+X9LOY=";
   };
 
   strictDeps = true;
