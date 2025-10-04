From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_093/100]_fixup!_at-spi2-core:_2.56.2_=E2=86=92_2.57.2?=
Date: Sat, 04 Oct 2025 22:30:17 +0000
Message-ID: <448659.patch.7c60db6c99e2@nixpkgs.nixlore.dev>
In-Reply-To: <448659@nixpkgs.nixlore.dev>
References: <448659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448659/commits/7c60db6c99e295552d09cfe49165ec33a782c48e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 22b6b24182ba9d977db32ba2430964f2d6173587)
---
 pkgs/by-name/at/at-spi2-core/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix
index 89a99a63ce76..ff168d3bcf99 100644
--- a/pkgs/by-name/at/at-spi2-core/package.nix
+++ b/pkgs/by-name/at/at-spi2-core/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  python3,
   gobject-introspection,
   buildPackages,
   withIntrospection ?
@@ -41,11 +42,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-o4aSqsF09zt3SsYLp5XAwMYLpW1BNLag7APmSBZ0xgo=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     glib
     meson
     ninja
     pkg-config
+    python3
     makeWrapper
     python3
   ]
