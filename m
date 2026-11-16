From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reposilite: 3.6.6 -> 3.6.7
Date: Mon, 16 Nov 2026 14:42:24 +0000
Message-ID: <589052.patch.d75da85d5b40@nixpkgs.nixlore.dev>
In-Reply-To: <589052@nixpkgs.nixlore.dev>
References: <589052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589052/commits/d75da85d5b40261578a09b6e600891f205c52f0c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7434d833c916d80d0bc6255f2c3acc921d0c4603)
---
 pkgs/by-name/re/reposilite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reposilite/package.nix b/pkgs/by-name/re/reposilite/package.nix
index aeca6bbdf0cc..1880a8a70624 100644
--- a/pkgs/by-name/re/reposilite/package.nix
+++ b/pkgs/by-name/re/reposilite/package.nix
@@ -18,11 +18,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "Reposilite";
-  version = "3.6.6";
+  version = "3.6.7";
 
   src = fetchurl {
     url = "https://maven.reposilite.com/releases/com/reposilite/reposilite/${finalAttrs.version}/reposilite-${finalAttrs.version}-all.jar";
-    hash = "sha256-SmBThMFLhK+IEdR5f0HfU8aOPSr8qHz6VZoZbWfVmLY=";
+    hash = "sha256-aXTV1F3+ziY4pGA/PKgS6YgUqzMN8DNr/3JgFfdSMo0=";
   };
 
   dontUnpack = true;
