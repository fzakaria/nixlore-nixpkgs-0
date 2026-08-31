From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak: 26.7.2 -> 26.7.3
Date: Mon, 31 Aug 2026 20:21:28 +0000
Message-ID: <558530.patch.0a49aa1e7c53@nixpkgs.nixlore.dev>
In-Reply-To: <558530@nixpkgs.nixlore.dev>
References: <558530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558530/commits/0a49aa1e7c53a6385a372af1956faf2a21077432
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/keycloak/keycloak/releases/tag/26.7.3

fixes:
- CVE-2026-35563
- CVE-2026-16093
- CVE-2026-16072
- CVE-2026-16108
- CVE-2026-16105
- CVE-2026-16089
- CVE-2026-16104
- CVE-2026-16106
- CVE-2026-17059
- CVE-2026-18218
- CVE-2026-18215
- CVE-2026-18201
- CVE-2026-18209
- CVE-2026-18214
- CVE-2026-18571
- CVE-2026-18572
- CVE-2026-18573
- CVE-2026-18570
- CVE-2026-19729
- CVE-2026-79652

(cherry picked from commit 63afcf4ad21736fde732d1108483ba95c387595a)
---
 pkgs/by-name/ke/keycloak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index 2dc77cb1703c..bee753ed7b5d 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -24,11 +24,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "keycloak";
-  version = "26.7.2";
+  version = "26.7.3";
 
   src = fetchzip {
     url = "https://github.com/keycloak/keycloak/releases/download/${finalAttrs.version}/keycloak-${finalAttrs.version}.zip";
-    hash = "sha256-D4Hj4OHX8veFjIDbvbQN0E7C2oHVpbD2U4TV1Z8fZ8Y=";
+    hash = "sha256-SmzyvfVPaaUSbyH7/+XjCzwsz+YT5m6rpnLKJULSR/4=";
   };
 
   nativeBuildInputs = [
