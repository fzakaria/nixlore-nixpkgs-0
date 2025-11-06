From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shader-slang: 2025.21.1 -> 2025.21.2-test
Date: Thu, 06 Nov 2025 01:46:02 +0000
Message-ID: <459000.patch.c0aec09a3c2d@nixpkgs.nixlore.dev>
In-Reply-To: <459000@nixpkgs.nixlore.dev>
References: <459000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459000/commits/c0aec09a3c2dc370249022154cf41b23ebd0323f
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/shader-slang/slang/releases/tag/v2025.21.2-test
---
 pkgs/by-name/sh/shader-slang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index 368c9ae48397..e9fb65de4694 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shader-slang";
-  version = "2025.21.1";
+  version = "2025.21.2-test";
 
   src = fetchFromGitHub {
     owner = "shader-slang";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z6nTgVQaXFKmFeTZTltrlv46IdptwaOssh0PQIBUv+U=";
+    hash = "sha256-9sQwtsxoI53R2IMzChCtR2FrTqYGOm6wxIxc/DXvBDY=";
     fetchSubmodules = true;
   };
 
