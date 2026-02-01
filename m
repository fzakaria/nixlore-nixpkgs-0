From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] keycloak.plugins.keycloak-magic-link: 0.38 -> 0.52
Date: Sun, 01 Feb 2026 20:32:56 +0000
Message-ID: <486021.patch.0521a7946f83@nixpkgs.nixlore.dev>
In-Reply-To: <486021@nixpkgs.nixlore.dev>
References: <486021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486021/commits/0521a7946f8317ad2ec39cba7f76ba0268a1796a
X-GitHub-Login: schnipseljagd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e78cce18cf3a3783548abc419b18f8f146efc35c)
---
 .../ke/keycloak/keycloak-magic-link/default.nix       | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix b/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix
index 8d0c2999fdd0..5db1733749cb 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix
@@ -6,16 +6,16 @@
 }:
 maven.buildMavenPackage rec {
   pname = "keycloak-magic-link";
-  version = "0.38";
+  version = "0.52";
 
   src = fetchFromGitHub {
     owner = "p2-inc";
     repo = "keycloak-magic-link";
     tag = "v${version}";
-    hash = "sha256-+fhWxAUlt9UVM81Ua2Mwek3D5Kzzk/Tsugbo0fLyxiA=";
+    hash = "sha256-giKhcK/bRSYUfix0ttuk9gs2q3A+4dDlayN15tuJhcY=";
   };
 
-  mvnHash = "sha256-edBdooR+KqY0JKwxdwTd5AxJ0qn3MV9xLrqYukIq2oY=";
+  mvnHash = "sha256-x9o83Azzep27jQXjxJoTga6B+mELSAtho568yHKz42k=";
 
   installPhase = ''
     runHook preInstall
@@ -29,6 +29,9 @@ maven.buildMavenPackage rec {
     homepage = "https://github.com/p2-inc/keycloak-magic-link";
     description = "Magic Link Authentication for Keycloak";
     license = lib.licenses.elastic20;
-    maintainers = with lib.maintainers; [ lykos153 ];
+    maintainers = with lib.maintainers; [
+      lykos153
+      anish
+    ];
   };
 }
