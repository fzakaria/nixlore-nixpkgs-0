From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swaymux: 1.1 -> 1.1.1
Date: Sun, 04 Oct 2026 11:57:24 +0000
Message-ID: <570133.patch.85e85a2da816@nixpkgs.nixlore.dev>
In-Reply-To: <570133@nixpkgs.nixlore.dev>
References: <570133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570133/commits/85e85a2da816c74478df58715e15fafcf3d98140
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.grimmauld.de/Grimmauld/swaymux/commits/branch/main
---
 pkgs/by-name/sw/swaymux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swaymux/package.nix b/pkgs/by-name/sw/swaymux/package.nix
index 719b04d62feb..9aebd885087f 100644
--- a/pkgs/by-name/sw/swaymux/package.nix
+++ b/pkgs/by-name/sw/swaymux/package.nix
@@ -8,7 +8,7 @@
   nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.1";
+  version = "1.1.1";
   pname = "swaymux";
 
   src = fetchFromGitea {
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "git.grimmauld.de";
     owner = "Grimmauld";
     repo = "swaymux";
-    hash = "sha256-OMJ9wKNuvD1Z9KV7Bp7aIA5gWbBl9PmTdGcGegE0vqM=";
+    hash = "sha256-pe0YrhRJdy/3GePzM1RD1vQ0fGisImNHKzGMFeYQN88=";
   };
 
   buildInputs = [
