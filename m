From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] shader-slang: 2025.22.2-test -> 2025.23.1
Date: Sat, 22 Nov 2025 01:26:01 +0000
Message-ID: <463896.patch.51149134a69d@nixpkgs.nixlore.dev>
In-Reply-To: <463896@nixpkgs.nixlore.dev>
References: <463896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463896/commits/51149134a69d72e6382e12e426059b1134c1fb39
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/shader-slang/slang/releases/tag/v2025.23.1
---
 pkgs/by-name/sh/shader-slang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index 0614d79708f2..2b604340cb9b 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shader-slang";
-  version = "2025.22.2-test";
+  version = "2025.23.1";
 
   src = fetchFromGitHub {
     owner = "shader-slang";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BHbAlh2zNSnvciugF+Q78QvUR+g/NCBuwhEKTcZTt+I=";
+    hash = "sha256-2kY1CwTkQfCTpk5cwFYVQzs1fxqtrxfdQD/dEWVr/xg=";
     fetchSubmodules = true;
   };
 
