From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] biblioteca: 1.7 -> 1.8
Date: Thu, 01 Oct 2026 19:46:37 +0000
Message-ID: <569148.patch.beb9af9a4e1a@nixpkgs.nixlore.dev>
In-Reply-To: <569148@nixpkgs.nixlore.dev>
References: <569148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569148/commits/beb9af9a4e1a4ca04ebe8eedc17a316d5fab2a8f
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/workbenchdev/Biblioteca/compare/v1.7...v1.8
---
 pkgs/by-name/bi/biblioteca/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/biblioteca/package.nix b/pkgs/by-name/bi/biblioteca/package.nix
index 8c8bba890b5c..5979b4a68ed7 100644
--- a/pkgs/by-name/bi/biblioteca/package.nix
+++ b/pkgs/by-name/bi/biblioteca/package.nix
@@ -24,14 +24,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "biblioteca";
-  version = "1.7";
+  version = "1.8";
 
   src = fetchFromGitHub {
     owner = "workbenchdev";
     repo = "Biblioteca";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-PRm/4t0f8AExOFXCcV7S+JIKkJgYP1gego2xTUbj7FY=";
+    hash = "sha256-XhmtQyy4OMloeo+LVlNEnXW5KnkLmQq2B6J6W2Mjd1w=";
   };
 
   patches = [
