From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kid3: 3.10.1 -> 3.10.2
Date: Sat, 10 Oct 2026 13:58:02 +0000
Message-ID: <572498.patch.7ac0a150617f@nixpkgs.nixlore.dev>
In-Reply-To: <572498@nixpkgs.nixlore.dev>
References: <572498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572498/commits/7ac0a150617f7d3dc1bd4495aff0335d511e543f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d72692aa203255499625318582d8a67874ebde16)
---
 pkgs/by-name/ki/kid3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kid3/package.nix b/pkgs/by-name/ki/kid3/package.nix
index 76f934dcdb77..986bce0dd33d 100644
--- a/pkgs/by-name/ki/kid3/package.nix
+++ b/pkgs/by-name/ki/kid3/package.nix
@@ -42,11 +42,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "kid3";
-  version = "3.10.1";
+  version = "3.10.2";
 
   src = fetchurl {
     url = "mirror://kde/stable/kid3/${finalAttrs.version}/kid3-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Agw1fHTDnJMUNbSedAkyjQt/baVJG1jC9zLtcjbqmkU=";
+    hash = "sha256-zndrh95PfzXMUiO8hcFsdsKvuSmLGnP6eVc4vhZQN7s=";
   };
 
   nativeBuildInputs = [
