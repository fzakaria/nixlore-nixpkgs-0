From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] shader-slang: 2025.22.1 -> 2025.22.2-test
Date: Sat, 22 Nov 2025 01:26:00 +0000
Message-ID: <463896.patch.7c554918607d@nixpkgs.nixlore.dev>
In-Reply-To: <463896@nixpkgs.nixlore.dev>
References: <463896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463896/commits/7c554918607d53ec8eeb45ad283558861c770461
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/shader-slang/slang/releases/tag/v2025.22.2-test
---
 pkgs/by-name/sh/shader-slang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index 03341bc0ba39..0614d79708f2 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shader-slang";
-  version = "2025.22.1";
+  version = "2025.22.2-test";
 
   src = fetchFromGitHub {
     owner = "shader-slang";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aLiJXEnk3YoTYG9y64bFs4R0wukE7dXZOkdN70GGm2M=";
+    hash = "sha256-BHbAlh2zNSnvciugF+Q78QvUR+g/NCBuwhEKTcZTt+I=";
     fetchSubmodules = true;
   };
 
