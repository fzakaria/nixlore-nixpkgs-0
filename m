From: =?utf-8?q?Magnus_Gro=C3=9F?= <magnus@mggross.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cat9: 0-unstable-2024-06-17 -> 0-unstable-2025-12-26
Date: Sat, 27 Dec 2025 10:52:37 +0000
Message-ID: <474538.patch.e55c523a171e@nixpkgs.nixlore.dev>
In-Reply-To: <474538@nixpkgs.nixlore.dev>
References: <474538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474538/commits/e55c523a171ed8a4d947246a90cdc0f8c8326cd1
X-GitHub-Login: vimpostor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cat9/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/cat9/package.nix b/pkgs/by-name/ca/cat9/package.nix
index 87ab4e51f3f7..47d105555b55 100644
--- a/pkgs/by-name/ca/cat9/package.nix
+++ b/pkgs/by-name/ca/cat9/package.nix
@@ -1,18 +1,19 @@
 {
   lib,
-  fetchFromGitHub,
+  fetchFromGitea,
   stdenvNoCC,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cat9";
-  version = "0-unstable-2024-06-17";
+  version = "0-unstable-2025-12-26";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitea {
+    domain = "codeberg.org";
     owner = "letoram";
     repo = "cat9";
-    rev = "f00e8791c1826065d4a93ace12e55ab5732d17a7";
-    hash = "sha256-xFw6r7SQK0T5j7hVK3U39U2Q/qZow6Ad/R0Cl6nqUQw=";
+    rev = "8d2b30545c3e87c8f2e161d755b53c23a48bcf05";
+    hash = "sha256-KSXfa7K8SxnyPmSNCXZs8C+gGYxkLRu0MFbJ3cotSEQ=";
   };
 
   dontConfigure = true;
