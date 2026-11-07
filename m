From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] loupe: 50.0 -> 51.1 https://gitlab.gnome.org/GNOME/loupe/-/tags/51.0 https://gitlab.gnome.org/GNOME/loupe/-/tags/51.1
Date: Sat, 07 Nov 2026 03:42:10 +0000
Message-ID: <584258.patch.373fdaa2505a@nixpkgs.nixlore.dev>
In-Reply-To: <584258@nixpkgs.nixlore.dev>
References: <584258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584258/commits/373fdaa2505a79f3764e02419ee453a1348608cd
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/loupe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/loupe/package.nix b/pkgs/by-name/lo/loupe/package.nix
index c5befdebb201..64d61a3d3d2c 100644
--- a/pkgs/by-name/lo/loupe/package.nix
+++ b/pkgs/by-name/lo/loupe/package.nix
@@ -25,16 +25,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "loupe";
-  version = "50.0";
+  version = "51.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/loupe/${lib.versions.major finalAttrs.version}/loupe-${finalAttrs.version}.tar.xz";
-    hash = "sha256-euT7rl4ZMWqmQMVvgNxaeRRIpi3Y8P8G4ppYutgTqZQ=";
+    hash = "sha256-o4kH0Bu24Ceut3LRC8bML5L95U0gkPY1LcqOhGBudzA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-I4z5qjX10AUuwk+JdX/1ZU0uCAVPQj8HkEc+n9aMczE=";
+    hash = "sha256-WYdc8GoMgYimQ+dck64atwQqu5vOuP8oCWgv1sOwygQ=";
   };
 
   postPatch = ''
