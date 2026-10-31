From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] clevis: don't require asciidoc-full
Date: Sat, 31 Oct 2026 18:57:14 +0000
Message-ID: <581497.patch.663f63c7a51d@nixpkgs.nixlore.dev>
In-Reply-To: <581497@nixpkgs.nixlore.dev>
References: <581497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581497/commits/663f63c7a51df585879675d24d9c372bcd5328f2
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clevis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
index e28fc0a20e78..706550f2d4bf 100644
--- a/pkgs/by-name/cl/clevis/package.nix
+++ b/pkgs/by-name/cl/clevis/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  asciidoc-full,
+  asciidoc,
   coreutils,
   cryptsetup,
   curl,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    asciidoc-full
+    asciidoc
     makeWrapper
     meson
     ninja
