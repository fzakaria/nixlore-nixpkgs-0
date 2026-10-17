From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enzyme: 0.0.302 -> 0.0.303
Date: Sat, 17 Oct 2026 13:34:27 +0000
Message-ID: <575262.patch.a95b4b64afee@nixpkgs.nixlore.dev>
In-Reply-To: <575262@nixpkgs.nixlore.dev>
References: <575262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575262/commits/a95b4b64afee57b9ab9ce661e7ea8759d82ffb6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enzyme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/enzyme/package.nix b/pkgs/by-name/en/enzyme/package.nix
index 0ffda01f74be..d03a4fff0883 100644
--- a/pkgs/by-name/en/enzyme/package.nix
+++ b/pkgs/by-name/en/enzyme/package.nix
@@ -7,13 +7,13 @@
 }:
 llvmPackages.stdenv.mkDerivation rec {
   pname = "enzyme";
-  version = "0.0.302";
+  version = "0.0.303";
 
   src = fetchFromGitHub {
     owner = "EnzymeAD";
     repo = "Enzyme";
     rev = "v${version}";
-    hash = "sha256-x/w7qBpf8gn1r+mPVoYFWK+y9tMvzdFX/fZsUGOVeEw=";
+    hash = "sha256-L/Ais8bWWlst2r0qRrPyK5Rr3FqmmlKK0lpnDZPsPDM=";
   };
 
   postPatch = ''
