From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxtst: 1.2.5 -> 1.2.6
Date: Fri, 16 Oct 2026 21:39:28 +0000
Message-ID: <574999.patch.a107f0bec3c7@nixpkgs.nixlore.dev>
In-Reply-To: <574999@nixpkgs.nixlore.dev>
References: <574999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574999/commits/a107f0bec3c7af4c37b3e67ec3442a7f1118d323
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxtst/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxtst/package.nix b/pkgs/by-name/li/libxtst/package.nix
index 6cd9ababca26..64a7a683d3b6 100644
--- a/pkgs/by-name/li/libxtst/package.nix
+++ b/pkgs/by-name/li/libxtst/package.nix
@@ -12,11 +12,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxtst";
-  version = "1.2.5";
+  version = "1.2.6";
 
   src = fetchurl {
     url = "mirror://xorg/individual/lib/libXtst-${finalAttrs.version}.tar.xz";
-    hash = "sha256-tQ1MJblwCadEcGwQOcWY9NjmSRDJ/eOBmU4criNdkkI=";
+    hash = "sha256-+U8LN8B9gNh38+2iwkBcx+YqqYQvYxA1SqNJ49ZqT+U=";
   };
 
   strictDeps = true;
