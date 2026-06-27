From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toml-f: 0.5.1 -> 0.5.2
Date: Sat, 27 Jun 2026 09:36:28 +0000
Message-ID: <535968.patch.f2c4bc604743@nixpkgs.nixlore.dev>
In-Reply-To: <535968@nixpkgs.nixlore.dev>
References: <535968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535968/commits/f2c4bc604743fc7083a84eba6f6392f76a28f728
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toml-f/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/toml-f/package.nix b/pkgs/by-name/to/toml-f/package.nix
index 436c9b5fda1c..1f6c36017a8a 100644
--- a/pkgs/by-name/to/toml-f/package.nix
+++ b/pkgs/by-name/to/toml-f/package.nix
@@ -20,7 +20,7 @@ assert (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "toml-f";
-  version = "0.5.1";
+  version = "0.5.2";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "toml-f";
     repo = "toml-f";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lReez2rSAJVnLFngjUYgGkm+HUDH8VsCC2m9zYOOr4A=";
+    hash = "sha256-26aFgG6NsrqN5q0A5MYItxVpjIQaBEg5P0LIeDnNyuA=";
   };
 
   patches = [
