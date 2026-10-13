From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak: 26.8.0 -> 26.8.1
Date: Tue, 13 Oct 2026 16:50:42 +0000
Message-ID: <573661.patch.a00c7c830671@nixpkgs.nixlore.dev>
In-Reply-To: <573661@nixpkgs.nixlore.dev>
References: <573661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573661/commits/a00c7c83067195b46362d1b91db70b597ab537ea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/keycloak/keycloak/releases/tag/26.8.1
fixes:

- CVE-2026-15943
- CVE-2026-18569
- CVE-2026-82968
- CVE-2026-94001
- CVE-2026-94000
- CVE-2026-94218
- CVE-2026-94215
- CVE-2026-94213
- CVE-2026-94217
- CVE-2026-96446
- CVE-2026-96445
- CVE-2026-97177
- CVE-2026-95503
- CVE-2026-97311
- CVE-2026-97846
- CVE-2026-101333
- CVE-2026-91777
- CVE-2026-103884
- CVE-2026-107121

(cherry picked from commit 7b8f45c8f4d5b16a175cc0aabe0527e4d4761b91)
---
 pkgs/by-name/ke/keycloak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index 99673894190d..c506e86042d8 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -24,11 +24,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "keycloak";
-  version = "26.8.0";
+  version = "26.8.1";
 
   src = fetchzip {
     url = "https://github.com/keycloak/keycloak/releases/download/${finalAttrs.version}/keycloak-${finalAttrs.version}.zip";
-    hash = "sha256-bf67jbgJQoZC6Ud258Jh0Qb8L91tj0KB1s7UbVOkf/U=";
+    hash = "sha256-OR/BHY56y0htVDiFYk6RcPqYu2RdH26ShC7+20G0Jo0=";
   };
 
   nativeBuildInputs = [
