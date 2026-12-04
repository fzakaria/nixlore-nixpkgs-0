From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kstars: 3.8.5 -> 3.8.6
Date: Fri, 04 Dec 2026 21:20:43 +0000
Message-ID: <597664.patch.4d7cf36335a7@nixpkgs.nixlore.dev>
In-Reply-To: <597664@nixpkgs.nixlore.dev>
References: <597664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597664/commits/4d7cf36335a78953e136a9685c68e239c2708659
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e49527f7a5e960efe75218b817e19119ebf6ce6a)
---
 pkgs/by-name/ks/kstars/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ks/kstars/package.nix b/pkgs/by-name/ks/kstars/package.nix
index 20bad66ebc29..9778e1ae44c7 100644
--- a/pkgs/by-name/ks/kstars/package.nix
+++ b/pkgs/by-name/ks/kstars/package.nix
@@ -24,11 +24,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kstars";
-  version = "3.8.5";
+  version = "3.8.6";
 
   src = fetchurl {
     url = "mirror://kde/stable/kstars/${finalAttrs.version}/kstars-${finalAttrs.version}.tar.xz";
-    hash = "sha256-GPV4lEv7qAD3CRrvg1UNiY4MNr3f4pafe7h4B99g5bM=";
+    hash = "sha256-MUtdLYYHDaMXFxx9egK9VgXgOozO1U4gXoVSkugyxdY=";
   };
 
   nativeBuildInputs = with kdePackages; [
