From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak: 26.7.5 -> 26.8.0
Date: Mon, 12 Oct 2026 23:46:20 +0000
Message-ID: <573418.patch.d82a4114fa3a@nixpkgs.nixlore.dev>
In-Reply-To: <573418@nixpkgs.nixlore.dev>
References: <573418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573418/commits/d82a4114fa3aeeb43d37e4b92a8f45cbe8523e9c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8facec4370410fd625c91cca4c0645129714ea20)
---
 pkgs/by-name/ke/keycloak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index 415ee07caa24..99673894190d 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -24,11 +24,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "keycloak";
-  version = "26.7.5";
+  version = "26.8.0";
 
   src = fetchzip {
     url = "https://github.com/keycloak/keycloak/releases/download/${finalAttrs.version}/keycloak-${finalAttrs.version}.zip";
-    hash = "sha256-R0W9ehKjs/1DGF/ZwTb2Mo5ZBo4ceCQqcDM0J9+jBNU=";
+    hash = "sha256-bf67jbgJQoZC6Ud258Jh0Qb8L91tj0KB1s7UbVOkf/U=";
   };
 
   nativeBuildInputs = [
