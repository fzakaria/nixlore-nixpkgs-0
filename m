From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] bazaar: 0.10.0 -> 0.10.1
Date: Sat, 07 Nov 2026 15:11:27 +0000
Message-ID: <584533.patch.1984129d2935@nixpkgs.nixlore.dev>
In-Reply-To: <584533@nixpkgs.nixlore.dev>
References: <584533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584533/commits/1984129d2935fe77f4f34d1fa46ca61d2ae0a675
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/World/bazaar/-/releases/v0.10.1

diff: https://gitlab.gnome.org/World/bazaar/-/compare/v0.10.0...v0.10.1
---
 pkgs/by-name/ba/bazaar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
index 62b74a0d75e0..5942fee777ce 100644
--- a/pkgs/by-name/ba/bazaar/package.nix
+++ b/pkgs/by-name/ba/bazaar/package.nix
@@ -37,7 +37,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bazaar";
-  version = "0.10.0";
+  version = "0.10.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "World";
     repo = "bazaar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ahcyVcI0h+ZCfSA/3HKuaC3iyeXcwW2O32oxsXF0Pg8=";
+    hash = "sha256-Pt3fhGyvshGnPNLPYNk/btYTz6D4sftJpCJuwFcbkbs=";
   };
 
   nativeBuildInputs = [
