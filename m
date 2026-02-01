From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isle-portable: set pname
Date: Sun, 01 Feb 2026 00:49:49 +0000
Message-ID: <485781.patch.d2cb760058de@nixpkgs.nixlore.dev>
In-Reply-To: <485781@nixpkgs.nixlore.dev>
References: <485781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485781/commits/d2cb760058def6fb54deb1cc7f8345b4ad6ad6ab
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isle-portable/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
index b337c74dd618..a439f485f87a 100644
--- a/pkgs/by-name/is/isle-portable/package.nix
+++ b/pkgs/by-name/is/isle-portable/package.nix
@@ -35,7 +35,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
-  name = "isle-portable";
+  pname = "isle-portable";
   version = "0-unstable-2025-11-15";
 
   src = fetchFromGitHub {
