From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lune: 0.11.0 -> 0.11.2
Date: Thu, 29 Oct 2026 17:23:04 +0000
Message-ID: <580603.patch.e595c10b0983@nixpkgs.nixlore.dev>
In-Reply-To: <580603@nixpkgs.nixlore.dev>
References: <580603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580603/commits/e595c10b0983f473d03b720aaf94107bcf898765
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lune/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lune/package.nix b/pkgs/by-name/lu/lune/package.nix
index ab2b20bf40d3..33ccc69123cd 100644
--- a/pkgs/by-name/lu/lune/package.nix
+++ b/pkgs/by-name/lu/lune/package.nix
@@ -9,17 +9,17 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "lune";
-  version = "0.11.0";
+  version = "0.11.2";
 
   src = fetchFromGitHub {
     owner = "lune-org";
     repo = "lune";
     tag = "v${version}";
-    hash = "sha256-LOwLCA1j3lxj+jiphNlJxSnnN70w7NKhVKm6LdXFI5s=";
+    hash = "sha256-kUW5V/iJO0tsJ+wTmEjuQ0wNTIkgFKhmOVZ3d2rPvus=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-QnLpJK5ORrRySYEVQ+asRB2fXoPISMZ93pkN8NiZAfY=";
+  cargoHash = "sha256-a2O4GIr9cAorECqOEbwqdUhCH+ODq72U9WNmLfHXqOI=";
 
   nativeBuildInputs = [ pkg-config ];
 
