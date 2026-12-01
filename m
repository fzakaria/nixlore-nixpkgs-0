From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haproxy: 3.4.8 -> 3.4.9
Date: Tue, 01 Dec 2026 18:20:33 +0000
Message-ID: <596211.patch.deb74e1933a6@nixpkgs.nixlore.dev>
In-Reply-To: <596211@nixpkgs.nixlore.dev>
References: <596211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596211/commits/deb74e1933a6a142ccb985cd91084fccd9825b5c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit baa7a46a7e4d7640f877c04cac14703b234b8519)
---
 pkgs/by-name/ha/haproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/haproxy/package.nix b/pkgs/by-name/ha/haproxy/package.nix
index ef7d14f4c598..83cde90e24dd 100644
--- a/pkgs/by-name/ha/haproxy/package.nix
+++ b/pkgs/by-name/ha/haproxy/package.nix
@@ -39,11 +39,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "haproxy";
-  version = "3.4.8";
+  version = "3.4.9";
 
   src = fetchurl {
     url = "https://www.haproxy.org/download/${lib.versions.majorMinor finalAttrs.version}/src/haproxy-${finalAttrs.version}.tar.gz";
-    hash = "sha256-AkvVIabLvjK0JoUxR+a71qibEHxaNBRIRhk/7lt8btE=";
+    hash = "sha256-iWxVtgKewqhBYX6SoyejNfNqiWjn1RpH6toVlnPC8yA=";
   };
 
   buildInputs = [
