From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/51] webkitgtk_{6_0,4_1}: remove unused nettle dependency
Date: Mon, 07 Dec 2026 22:57:48 +0000
Message-ID: <598990.patch.eeb1262b1470@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/eeb1262b1470df3ee36cf2454d3acb30dbc7865a
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webkitgtk_6_0/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/we/webkitgtk_6_0/package.nix b/pkgs/by-name/we/webkitgtk_6_0/package.nix
index e248510e3843..595b2bb10f3c 100644
--- a/pkgs/by-name/we/webkitgtk_6_0/package.nix
+++ b/pkgs/by-name/we/webkitgtk_6_0/package.nix
@@ -38,7 +38,6 @@
   icu,
   libsysprof-capture,
   libpthread-stubs,
-  nettle,
   libtasn1,
   p11-kit,
   libedit,
@@ -176,7 +175,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     libxml2
     libxslt
     libbacktrace
-    nettle
     p11-kit
     sqlite
   ]
