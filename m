From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnumeric: 1.12.61 -> 1.12.62
Date: Fri, 25 Sep 2026 20:14:16 +0000
Message-ID: <566943.patch.debdd8af73bb@nixpkgs.nixlore.dev>
In-Reply-To: <566943@nixpkgs.nixlore.dev>
References: <566943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566943/commits/debdd8af73bbf03d05401c96706eab6ab5e1bc57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnumeric/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnumeric/package.nix b/pkgs/by-name/gn/gnumeric/package.nix
index e00ae2613cfe..1411462bdee8 100644
--- a/pkgs/by-name/gn/gnumeric/package.nix
+++ b/pkgs/by-name/gn/gnumeric/package.nix
@@ -26,14 +26,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnumeric";
-  version = "1.12.61";
+  version = "1.12.62";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "gnumeric";
     tag = "GNUMERIC_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-SrAFYLCYacTobOmb+Jk4f4OWVLcWS8aq8OBFrdwYcbE=";
+    hash = "sha256-vMXT0KhzQqjyovZAP4Uh27mWsmRz+21p4PAdJJYMhoc=";
   };
 
   postPatch = ''
