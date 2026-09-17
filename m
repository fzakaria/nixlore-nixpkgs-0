From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jibri: 8.0-205-g206e038 -> 8.0-235-g87bcd3c
Date: Thu, 17 Sep 2026 04:13:38 +0000
Message-ID: <564100.patch.1f38c5a2f5c0@nixpkgs.nixlore.dev>
In-Reply-To: <564100@nixpkgs.nixlore.dev>
References: <564100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564100/commits/1f38c5a2f5c0ca0a5a01b57ce762b9414b131e85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jibri/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jibri/package.nix b/pkgs/by-name/ji/jibri/package.nix
index 67c1a201bde4..2102aeceee37 100644
--- a/pkgs/by-name/ji/jibri/package.nix
+++ b/pkgs/by-name/ji/jibri/package.nix
@@ -24,10 +24,10 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "jibri";
-  version = "8.0-205-g206e038";
+  version = "8.0-235-g87bcd3c";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/jibri_${finalAttrs.version}-1_all.deb";
-    hash = "sha256-DJyBNjCgesg0P1SSU8mi3vVN9TK5sU/eLS1PLzEsIRE=";
+    hash = "sha256-4OAe3Sfi7gXNqAY5GgyHDeA0BJeaTtYfOTiAeGnyhrU=";
   };
 
   dontBuild = true;
