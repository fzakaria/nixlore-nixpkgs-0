From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folia-major: 0.7.0 -> 0.7.3
Date: Sun, 06 Sep 2026 12:14:03 +0000
Message-ID: <560515.patch.064e21331125@nixpkgs.nixlore.dev>
In-Reply-To: <560515@nixpkgs.nixlore.dev>
References: <560515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560515/commits/064e213311259e2129a71ee6d925b3e0bf0477b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folia-major/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/folia-major/package.nix b/pkgs/by-name/fo/folia-major/package.nix
index 6deb22d7a9ac..da766e755b30 100644
--- a/pkgs/by-name/fo/folia-major/package.nix
+++ b/pkgs/by-name/fo/folia-major/package.nix
@@ -22,7 +22,7 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "folia-major";
-  version = "0.7.0";
+  version = "0.7.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -31,10 +31,10 @@ buildNpmPackage (finalAttrs: {
     owner = "chthollyphile";
     repo = "folia-major";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vVWE4k5GDyGuv20rLjR4DNMN+A6qyBNzUyJYNvAZo64=";
+    hash = "sha256-EwPD9apPbR0wnBKu6V8LkbXgS4bn9zVmVDNt2rND2jE=";
   };
 
-  npmDepsHash = "sha256-N4sD1R921+1lviUBbgRejqm4Angb/XIpBFm8cuUP8Zc=";
+  npmDepsHash = "sha256-Gywa4OH1NE4Rz8OH6cX1Tn8/M6CyQd/XNeagxzjjb8I=";
 
   nativeBuildInputs = [
     makeWrapper
