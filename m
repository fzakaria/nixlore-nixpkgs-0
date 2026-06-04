From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] keycloak: 26.5.7 -> 26.6.1
Date: Thu, 04 Jun 2026 20:21:44 +0000
Message-ID: <528111.patch.7268b21c992b@nixpkgs.nixlore.dev>
In-Reply-To: <528111@nixpkgs.nixlore.dev>
References: <528111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528111/commits/7268b21c992b044634185e00792b7364d9dcd66c
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
- https://github.com/keycloak/keycloak/releases/tag/26.6.0
- https://github.com/keycloak/keycloak/releases/tag/26.6.1

Full changelog: https://github.com/keycloak/keycloak/compare/26.5.7...26.6.1

(cherry picked from commit 90224cab20008d43d75be7f0faac106eddb07ee8)
---
 pkgs/by-name/ke/keycloak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index 49d5e9a727ff..ab8c0b8013c5 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -24,11 +24,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "keycloak";
-  version = "26.5.7";
+  version = "26.6.1";
 
   src = fetchzip {
     url = "https://github.com/keycloak/keycloak/releases/download/${finalAttrs.version}/keycloak-${finalAttrs.version}.zip";
-    hash = "sha256-Brd/tRed8SmY4mzNScLqJDmGLdCFskEGeBbnKOoJ10s=";
+    hash = "sha256-nAINLLwC3H9FNwjcj0xUSy/TwpDA6+LQI1IqMtMxaCM=";
   };
 
   nativeBuildInputs = [
