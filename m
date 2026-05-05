From: "Nathan Mills" <38995150+Quipyowert2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torcs: 1.3.8 -> 1.3.9
Date: Tue, 05 May 2026 20:20:30 +0000
Message-ID: <517015.patch.b261cc609e25@nixpkgs.nixlore.dev>
In-Reply-To: <517015@nixpkgs.nixlore.dev>
References: <517015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517015/commits/b261cc609e258251c39b52e5b2f8159515c9d6ab
X-GitHub-Login: Quipyowert2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://sourceforge.net/p/torcs/code/ci/master/tree/torcs/torcs/doc/changelogs/1_3_9.txt
---
 pkgs/by-name/to/torcs/without-data.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/torcs/without-data.nix b/pkgs/by-name/to/torcs/without-data.nix
index fc33dbc6b556..07a10262b220 100644
--- a/pkgs/by-name/to/torcs/without-data.nix
+++ b/pkgs/by-name/to/torcs/without-data.nix
@@ -25,11 +25,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "torcs-without-data";
-  version = "1.3.8";
+  version = "1.3.9";
 
   src = fetchurl {
-    url = "mirror://sourceforge/torcs/torcs-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-S5Z3NUX7NkEZgqbziXIF64/VciedTOVp8s4HsI6Jp68=";
+    url = "mirror://sourceforge/torcs/all-in-one/${finalAttrs.version}/torcs-${finalAttrs.version}.tar.bz2";
+    sha256 = "sha256-+caehtKQKVRnRRsB14ONhQBbphNkSm/oo/hafGoDzUw=";
   };
 
   patches = [
