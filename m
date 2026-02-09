From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] shadow: 4.19.2 -> 4.19.3
Date: Mon, 09 Feb 2026 21:55:39 +0000
Message-ID: <488875.patch.762c78590b41@nixpkgs.nixlore.dev>
In-Reply-To: <488875@nixpkgs.nixlore.dev>
References: <488875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488875/commits/762c78590b41062be4edd3ed095f6d7eaeae80b2
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/shadow-maint/shadow/releases/tag/4.19.3
Diff: https://github.com/shadow-maint/shadow/compare/4.19.2...4.19.3
---
 pkgs/by-name/sh/shadow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index cf3a2193cbc8..ed4785663882 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -33,13 +33,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shadow";
-  version = "4.19.2";
+  version = "4.19.3";
 
   src = fetchFromGitHub {
     owner = "shadow-maint";
     repo = "shadow";
     tag = finalAttrs.version;
-    hash = "sha256-MtZq5+4CilIpCwJs1a5ZCnPclQgkYSOeYXG2XSUmkJE=";
+    hash = "sha256-fnsiztMXaLmsOMIwl+wW/QArvbawtow91jZ4k0bz65U=";
   };
 
   outputs = [
