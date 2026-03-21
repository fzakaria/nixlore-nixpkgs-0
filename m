From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak: 26.5.5 -> 26.5.6
Date: Sat, 21 Mar 2026 15:23:00 +0000
Message-ID: <501971.patch.f9c53749f801@nixpkgs.nixlore.dev>
In-Reply-To: <501971@nixpkgs.nixlore.dev>
References: <501971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501971/commits/f9c53749f8018e401cbce1e91a3b9caae8609300
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/keycloak/keycloak/releases/tag/26.5.6
Full changelog: https://github.com/keycloak/keycloak/compare/26.5.5...26.5.6

(cherry picked from commit af0b3d6e368ea4623f0bd62eb25b96154de51d11)
---
 pkgs/by-name/ke/keycloak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index c9b45b475fe5..f23b6ec54046 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -24,11 +24,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "keycloak";
-  version = "26.5.5";
+  version = "26.5.6";
 
   src = fetchzip {
     url = "https://github.com/keycloak/keycloak/releases/download/${finalAttrs.version}/keycloak-${finalAttrs.version}.zip";
-    hash = "sha256-k6keuENMQ1S+4YN67E6vc48W8x4Le0Bw9E1+UBLyxh0=";
+    hash = "sha256-lkBSzM0kPYe3301EJkY/NShaKpBz+7NuAK/MPNLwMX4=";
   };
 
   nativeBuildInputs = [
