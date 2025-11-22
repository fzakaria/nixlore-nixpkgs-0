From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] shader-slang: 2025.23.1 -> 2025.23.2
Date: Sat, 22 Nov 2025 01:26:02 +0000
Message-ID: <463896.patch.8e43a075d2d0@nixpkgs.nixlore.dev>
In-Reply-To: <463896@nixpkgs.nixlore.dev>
References: <463896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463896/commits/8e43a075d2d0badc1f842b5deca9a0877d9c2670
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/shader-slang/slang/releases/tag/v2025.23.2
---
 pkgs/by-name/sh/shader-slang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index 2b604340cb9b..ccec4829c59e 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shader-slang";
-  version = "2025.23.1";
+  version = "2025.23.2";
 
   src = fetchFromGitHub {
     owner = "shader-slang";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2kY1CwTkQfCTpk5cwFYVQzs1fxqtrxfdQD/dEWVr/xg=";
+    hash = "sha256-0ObeF738eBPBR1ezY2yOHSXHyz1l6JRr7RSXc65ahEw=";
     fetchSubmodules = true;
   };
 
