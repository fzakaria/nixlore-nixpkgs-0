From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siege: 4.2.0 -> 4.2.2
Date: Wed, 28 Oct 2026 01:10:20 +0000
Message-ID: <579879.patch.96f23692d1c1@nixpkgs.nixlore.dev>
In-Reply-To: <579879@nixpkgs.nixlore.dev>
References: <579879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579879/commits/96f23692d1c17d0f27ade027d7eb95f5cac39b88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siege/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/siege/package.nix b/pkgs/by-name/si/siege/package.nix
index 485a206e1781..a7eeb74f21d4 100644
--- a/pkgs/by-name/si/siege/package.nix
+++ b/pkgs/by-name/si/siege/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "siege";
-  version = "4.2.0";
+  version = "4.2.2";
 
   src = fetchurl {
     url = "https://download.joedog.org/siege/siege-${finalAttrs.version}.tar.gz";
-    hash = "sha256-eK9IL8ZV8c9ycP28MXFYHtTLMWMAn39PBW/Ct+LSRFM=";
+    hash = "sha256-wNW/rBEIaus4KIiKcb8nbtVMn6Dwry6tmB0rL6JCFBs=";
   };
 
   env =
