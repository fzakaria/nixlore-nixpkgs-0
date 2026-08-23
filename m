From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] euphonica: 0.99.6-beta -> 0.99.6-beta-1
Date: Sun, 23 Aug 2026 09:19:14 +0000
Message-ID: <555687.patch.deb22c69b89d@nixpkgs.nixlore.dev>
In-Reply-To: <555687@nixpkgs.nixlore.dev>
References: <555687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555687/commits/deb22c69b89ddfb39a04a0116f4b3f7fffdf70fa
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/htkhiem/euphonica/compare/v0.99.6-beta...v0.99.6-beta-1
---
 pkgs/by-name/eu/euphonica/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eu/euphonica/package.nix b/pkgs/by-name/eu/euphonica/package.nix
index 8535f598cc94..11c2fdc0f617 100644
--- a/pkgs/by-name/eu/euphonica/package.nix
+++ b/pkgs/by-name/eu/euphonica/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "euphonica";
-  version = "0.99.6-beta";
+  version = "0.99.6-beta-1";
 
   src = fetchFromGitHub {
     owner = "htkhiem";
     repo = "euphonica";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uAyoiHgpzcgpjEe0ugUe39kisjFJR136ZKXuOLKCH7E=";
+    hash = "sha256-R036fNNQGFg9lg+628MfyW0qo8tRIjA2vmZB9f4xtKE=";
     fetchSubmodules = true;
   };
 
