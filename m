From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enzyme: 0.0.295 -> 0.0.302
Date: Tue, 06 Oct 2026 11:02:29 +0000
Message-ID: <570841.patch.494fa2c9a05b@nixpkgs.nixlore.dev>
In-Reply-To: <570841@nixpkgs.nixlore.dev>
References: <570841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570841/commits/494fa2c9a05b7b90a3e49eabe2f5073fea092ec8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enzyme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/enzyme/package.nix b/pkgs/by-name/en/enzyme/package.nix
index cfe9f72b7e31..0ffda01f74be 100644
--- a/pkgs/by-name/en/enzyme/package.nix
+++ b/pkgs/by-name/en/enzyme/package.nix
@@ -7,13 +7,13 @@
 }:
 llvmPackages.stdenv.mkDerivation rec {
   pname = "enzyme";
-  version = "0.0.295";
+  version = "0.0.302";
 
   src = fetchFromGitHub {
     owner = "EnzymeAD";
     repo = "Enzyme";
     rev = "v${version}";
-    hash = "sha256-3mvz5R2VwINYKxfGADFFYImC2EAUpeMmsGWl/XURzdY=";
+    hash = "sha256-x/w7qBpf8gn1r+mPVoYFWK+y9tMvzdFX/fZsUGOVeEw=";
   };
 
   postPatch = ''
