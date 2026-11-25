From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odin: dev-2026-11a -> dev-2026-11
Date: Wed, 25 Nov 2026 21:11:15 +0000
Message-ID: <593282.patch.4e2b021ed551@nixpkgs.nixlore.dev>
In-Reply-To: <593282@nixpkgs.nixlore.dev>
References: <593282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593282/commits/4e2b021ed551fb8f371fbd01b54774e94744b893
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index 4fe772cee451..080e1d543815 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -24,17 +24,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "odin";
-  version = "dev-2026-11a";
+  version = "dev-2026-11";
 
   src = fetchFromGitHub {
     owner = "odin-lang";
     repo = "Odin";
     tag = finalAttrs.version;
-    hash = "sha256-LzvPcA6CA0p9DZi1cuFUizDPkVODMZ0OC9/y+NAO0Kc=";
+    hash = "sha256-626+yeBVtfY3Q7AzOY5vtSHSe8mvVDruC2RawzUu+eg=";
   };
 
   patches = [
-    ./darwin-remove-impure-links.patch
     # The default behavior is to use the statically linked Raylib libraries,
     # but GLFW still attempts to load Xlib at runtime, which won't normally be
     # available on Nix based systems. Instead, use the "system" Raylib version,
