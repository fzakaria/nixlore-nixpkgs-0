From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siege: 4.1.7 -> 4.2.0
Date: Wed, 19 Aug 2026 00:36:52 +0000
Message-ID: <554130.patch.c0a0f4528604@nixpkgs.nixlore.dev>
In-Reply-To: <554130@nixpkgs.nixlore.dev>
References: <554130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554130/commits/c0a0f45286048c078621f593f4a1911700f8c26b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siege/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/siege/package.nix b/pkgs/by-name/si/siege/package.nix
index 647c4dcd3594..485a206e1781 100644
--- a/pkgs/by-name/si/siege/package.nix
+++ b/pkgs/by-name/si/siege/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "siege";
-  version = "4.1.7";
+  version = "4.2.0";
 
   src = fetchurl {
     url = "https://download.joedog.org/siege/siege-${finalAttrs.version}.tar.gz";
-    hash = "sha256-7BQM7dFZl5OD1g2+h6AVHCwSraeHkQlaj6hK5jW5MCY=";
+    hash = "sha256-eK9IL8ZV8c9ycP28MXFYHtTLMWMAn39PBW/Ct+LSRFM=";
   };
 
   env =
