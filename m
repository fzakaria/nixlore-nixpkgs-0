From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jibri: 8.0-235-g87bcd3c -> 8.0-245-gc238ad7
Date: Tue, 24 Nov 2026 07:55:28 +0000
Message-ID: <592464.patch.5ebca9cd0e26@nixpkgs.nixlore.dev>
In-Reply-To: <592464@nixpkgs.nixlore.dev>
References: <592464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592464/commits/5ebca9cd0e264b981b05a353dace7e9f1f69043a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jibri/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jibri/package.nix b/pkgs/by-name/ji/jibri/package.nix
index 2102aeceee37..638df5a30847 100644
--- a/pkgs/by-name/ji/jibri/package.nix
+++ b/pkgs/by-name/ji/jibri/package.nix
@@ -24,10 +24,10 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "jibri";
-  version = "8.0-235-g87bcd3c";
+  version = "8.0-245-gc238ad7";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/jibri_${finalAttrs.version}-1_all.deb";
-    hash = "sha256-4OAe3Sfi7gXNqAY5GgyHDeA0BJeaTtYfOTiAeGnyhrU=";
+    hash = "sha256-qZfpOa1uOniw6KIlH9ZQcOYMF0l0qis3G1dXazikB4g=";
   };
 
   dontBuild = true;
