From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasticscm-theme: 11.0.16.10216 -> 11.0.16.10303
Date: Thu, 02 Jul 2026 20:15:24 +0000
Message-ID: <537924.patch.a7488dedfa00@nixpkgs.nixlore.dev>
In-Reply-To: <537924@nixpkgs.nixlore.dev>
References: <537924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537924/commits/a7488dedfa002f1da8239a89d59e2685197377a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasticscm-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plasticscm-theme/package.nix b/pkgs/by-name/pl/plasticscm-theme/package.nix
index 676a174f3253..2063c76c6afc 100644
--- a/pkgs/by-name/pl/plasticscm-theme/package.nix
+++ b/pkgs/by-name/pl/plasticscm-theme/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "plasticscm-theme";
-  version = "11.0.16.10216";
+  version = "11.0.16.10303";
 
   src = fetchurl {
     url = "https://www.plasticscm.com/plasticrepo/stable/debian/amd64/plasticscm-theme_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-7L6PjdfkBZ2P1a/6q7NBlJyU39rj8Aw2tfE3iTLUKAo=";
+    hash = "sha256-prEL+oHC8mAYKXTuFWVkGP791O5XdNjvUDWfZP9Hzkg=";
     nativeBuildInputs = [ dpkg ];
     downloadToTemp = true;
     recursiveHash = true;
