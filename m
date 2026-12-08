From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] webkitgtk_{6_0,4_1}: remove unused nettle dependency
Date: Tue, 08 Dec 2026 13:13:51 +0000
Message-ID: <599239.patch.1e89bad13fc6@nixpkgs.nixlore.dev>
In-Reply-To: <599239@nixpkgs.nixlore.dev>
References: <599239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599239/commits/1e89bad13fc61f119cddc974eac0d25216f8cb6f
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
