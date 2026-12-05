From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] imgui: 1.91.4 -> 1.93.0
Date: Sat, 05 Dec 2026 12:55:19 +0000
Message-ID: <597916.patch.87b072b3fe6c@nixpkgs.nixlore.dev>
In-Reply-To: <597916@nixpkgs.nixlore.dev>
References: <597916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597916/commits/87b072b3fe6cd4995ecadc5da28633a78b912371
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ocornut/imgui/compare/v1.91.4...v1.93.0
(cherry picked from commit 2aa1a9fae87066b5b81e72e9886c3022426324f7)
---
 pkgs/by-name/im/imgui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imgui/package.nix b/pkgs/by-name/im/imgui/package.nix
index 7af8ec3963a7..c8aa5d670535 100644
--- a/pkgs/by-name/im/imgui/package.nix
+++ b/pkgs/by-name/im/imgui/package.nix
@@ -72,7 +72,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "imgui";
-  version = "1.91.4";
+  version = "1.93.0";
   outputs = [
     # Note: no "dev" because vcpkg installs include/ and imgui-config.cmake
     # into different prefixes but expects the merged layout at import time
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ocornut";
     repo = "imgui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6j4keBOAzbBDsV0+R4zTNlsltxz2dJDGI43UIrHXDNM=";
+    hash = "sha256-SSrZe05l78C2nea80JmK6Xc8VPYdnRkrOVXG1sYo2VE=";
   };
 
   cmakeRules = "${vcpkgSource}/ports/imgui";
