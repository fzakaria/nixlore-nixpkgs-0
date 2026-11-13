From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odin: dev-2026-11a -> dev-2026-11
Date: Fri, 13 Nov 2026 18:36:41 +0000
Message-ID: <587796.patch.25f41f830cf5@nixpkgs.nixlore.dev>
In-Reply-To: <587796@nixpkgs.nixlore.dev>
References: <587796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587796/commits/25f41f830cf5473cedaed6442ac4225143dca82b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index 4fe772cee451..1fde2d9e1b35 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -24,13 +24,13 @@ let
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
