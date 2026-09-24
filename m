From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tinycc: 0.9.27-unstable-2025-01-06 -> 0.9.27-unstable-2026-09-22
Date: Thu, 24 Sep 2026 04:19:19 +0000
Message-ID: <566388.patch.9a813f0a41b3@nixpkgs.nixlore.dev>
In-Reply-To: <566388@nixpkgs.nixlore.dev>
References: <566388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566388/commits/9a813f0a41b375b2e4626f31898c002687f5a40d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinycc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tinycc/package.nix b/pkgs/by-name/ti/tinycc/package.nix
index 6e7c36c2511b..0c90fa703339 100644
--- a/pkgs/by-name/ti/tinycc/package.nix
+++ b/pkgs/by-name/ti/tinycc/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "tcc";
-  version = "0.9.27-unstable-2025-01-06";
+  version = "0.9.27-unstable-2026-09-22";
 
   outputs = [
     "dev"
@@ -24,8 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchgit {
     url = "git://repo.or.cz/tinycc.git";
-    rev = "f6385c05308f715bdd2c06336801193a21d69b50";
-    hash = "sha256-tO3N+NplYy8QUOC2N3x0CO5Ui75j9bQzLSZQF1HQyhY=";
+    rev = "3dc99dbc82f8e07308c5d398136803e62f9676df";
+    hash = "sha256-qYsGgihowp2C6WFzbQuXEWgJG6evtu/10p5IH/ozIKY=";
   };
 
   nativeBuildInputs = [
