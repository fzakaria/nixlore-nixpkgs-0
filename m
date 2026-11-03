From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autoprefixer: 10.6.1 -> 10.6.2
Date: Tue, 03 Nov 2026 13:51:37 +0000
Message-ID: <582691.patch.4e21db49d5cb@nixpkgs.nixlore.dev>
In-Reply-To: <582691@nixpkgs.nixlore.dev>
References: <582691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582691/commits/4e21db49d5cb1600c2a82e6a897347e5804e3ddd
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autoprefixer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/autoprefixer/package.nix b/pkgs/by-name/au/autoprefixer/package.nix
index d84c4dce6776..0c7abca58311 100644
--- a/pkgs/by-name/au/autoprefixer/package.nix
+++ b/pkgs/by-name/au/autoprefixer/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "autoprefixer";
-  version = "10.6.1";
+  version = "10.6.2";
 
   src = fetchFromGitHub {
     owner = "postcss";
     repo = "autoprefixer";
     tag = finalAttrs.version;
-    hash = "sha256-RQmZrZDIeBej+yt4xN77opzxj5y0gI0wijdnLt/NeU0=";
+    hash = "sha256-yvIQqirAli3rEMr8z3UA3mvRB2e6QKsGP2LI8opPSeM=";
   };
 
   nativeBuildInputs = [
