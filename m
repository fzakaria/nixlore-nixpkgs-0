From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: 0.4.9.17 -> 0.4.9.18
Date: Wed, 02 Dec 2026 23:30:07 +0000
Message-ID: <596850.patch.99ea36e13b6a@nixpkgs.nixlore.dev>
In-Reply-To: <596850@nixpkgs.nixlore.dev>
References: <596850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596850/commits/99ea36e13b6ae750c7c3d452ce236a128943559e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://gitlab.torproject.org/tpo/core/tor/-/raw/tor-0.4.9.18/ReleaseNotes
diff: https://gitlab.torproject.org/tpo/core/tor/-/compare/tor-0.4.9.17...tor-0.4.9.18

(cherry picked from commit c9706db8395b37f67c8d6f41f28e629a2ce52f37)
---
 pkgs/by-name/to/tor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
index 9b20db262c75..7b1276363935 100644
--- a/pkgs/by-name/to/tor/package.nix
+++ b/pkgs/by-name/to/tor/package.nix
@@ -46,11 +46,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tor";
-  version = "0.4.9.17";
+  version = "0.4.9.18";
 
   src = fetchurl {
     url = "https://dist.torproject.org/tor-${finalAttrs.version}.tar.gz";
-    hash = "sha256-/zcsQe5wE1V/5bes2WyQmVCyenlZxZ/Lh8AlkWgvq+I=";
+    hash = "sha256-1AMh47n63YeD4snRYGWGWS8sZRhLHG6B0fvj/Vhs3Fk=";
   };
 
   outputs = [
