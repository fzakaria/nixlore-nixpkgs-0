From: "hetraeus" <fulmare90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leocad: 23.03 -> 25.09
Date: Wed, 03 Sep 2025 12:15:20 +0000
Message-ID: <439830.patch.969a5417ebff@nixpkgs.nixlore.dev>
In-Reply-To: <439830@nixpkgs.nixlore.dev>
References: <439830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439830/commits/969a5417ebff8a59f4dcd8da20c3104fb5287f31
X-GitHub-Login: hetraeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leocad/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/le/leocad/package.nix b/pkgs/by-name/le/leocad/package.nix
index 2e664479513d..1329142325e5 100644
--- a/pkgs/by-name/le/leocad/package.nix
+++ b/pkgs/by-name/le/leocad/package.nix
@@ -19,20 +19,20 @@
 
 let
   parts = fetchurl {
-    url = "https://web.archive.org/web/20241230062818/https://library.ldraw.org/library/updates/complete.zip";
-    hash = "sha256-0RIJYEU+MpE4MSfxk2HK5hQd8IsiPn2xEGUFmItzlk8=";
+    url = "https://web.archive.org/web/20250709230715/https://library.ldraw.org/library/updates/complete.zip";
+    hash = "sha256-Uy7YYE7LdcmgEGbt6DlljS3QCQxjcviLApFuu1p9GZ8=";
   };
 
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "leocad";
-  version = "23.03";
+  version = "25.09";
 
   src = fetchFromGitHub {
     owner = "leozide";
     repo = "leocad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IY9mr2gSMZL9pxiVTKH/f7rjsOvBDNgwVKpXA57oMGo=";
+    hash = "sha256-Utiy9JBKaPddb2yNv1Ta61KIB1vCsayZlxagn3or5UE=";
   };
 
   nativeBuildInputs = [
