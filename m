From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free42: 3.3.10 -> 3.3.11
Date: Mon, 19 Jan 2026 16:35:44 +0000
Message-ID: <481685.patch.9e8dbc7af7eb@nixpkgs.nixlore.dev>
In-Reply-To: <481685@nixpkgs.nixlore.dev>
References: <481685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481685/commits/9e8dbc7af7eb43e755d17b6050332d5583827ae7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e81fe99d58371016670361673adc72db38386d65)
---
 pkgs/by-name/fr/free42/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/free42/package.nix b/pkgs/by-name/fr/free42/package.nix
index 87335369dc90..64d3471da57f 100644
--- a/pkgs/by-name/fr/free42/package.nix
+++ b/pkgs/by-name/fr/free42/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "free42";
-  version = "3.3.10";
+  version = "3.3.11";
 
   src = fetchurl {
     url = "https://thomasokken.com/free42/upstream/free42-nologo-${version}.tgz";
-    hash = "sha256-Vh+Sh3oX1ICy0R6R4zu9Df2+ba2mM33qHtifINNpn7Y=";
+    hash = "sha256-Y9tV06K+1tZmoNBLS5tsOoLPjS2unTe8c0AYkHgDVVo=";
   };
 
   nativeBuildInputs = [
