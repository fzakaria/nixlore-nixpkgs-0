From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itgmaniaPackages.digital-dance: 1.1.4-unstable-2026-06-30 -> 1.1.5-unstable-2026-07-28
Date: Tue, 28 Jul 2026 19:03:36 +0000
Message-ID: <546794.patch.c5c01b21a144@nixpkgs.nixlore.dev>
In-Reply-To: <546794@nixpkgs.nixlore.dev>
References: <546794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546794/commits/c5c01b21a1444cb80589e47f83adb3fea430c934
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itgmania/themes/digital-dance.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/it/itgmania/themes/digital-dance.nix b/pkgs/by-name/it/itgmania/themes/digital-dance.nix
index f7ecc099fc25..507964063156 100644
--- a/pkgs/by-name/it/itgmania/themes/digital-dance.nix
+++ b/pkgs/by-name/it/itgmania/themes/digital-dance.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "digital-dance";
-  version = "1.1.4-unstable-2026-06-30";
+  version = "1.1.5-unstable-2026-07-28";
 
   src = fetchFromCodeberg {
     owner = "JNero";
     repo = "Digital-Dance-ITGMania";
-    rev = "90087bfd1182d1240f22e48fb348df52f784e799";
-    hash = "sha256-iZ3N1+epG8EF8H9KViI3fgtHeayxmWaumxkOOK9qK0c=";
+    rev = "2f3f1bd5b5e7e699bc842836634b50d424e6f778";
+    hash = "sha256-jNxN6/7KDPMlDMnQpj3MIk8Kt2rllT/f0fvmeMB5z1c=";
   };
 
   postInstall = ''
