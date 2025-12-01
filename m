From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-footnote: 0.1.1 -> 0.2.0
Date: Mon, 01 Dec 2025 01:04:16 +0000
Message-ID: <466698.patch.550488ca1553@nixpkgs.nixlore.dev>
In-Reply-To: <466698@nixpkgs.nixlore.dev>
References: <466698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466698/commits/550488ca1553558bfd88f531865d6867c8703709
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-footnote/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-footnote/package.nix b/pkgs/by-name/md/mdbook-footnote/package.nix
index 56b3c05cc0e4..bd0a45bec4a3 100644
--- a/pkgs/by-name/md/mdbook-footnote/package.nix
+++ b/pkgs/by-name/md/mdbook-footnote/package.nix
@@ -5,16 +5,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "mdbook-footnote";
-  version = "0.1.1";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "daviddrysdale";
     repo = "mdbook-footnote";
     tag = "v${version}";
-    hash = "sha256-WUMgm1hwsU9BeheLfb8Di0AfvVQ6j92kXxH2SyG3ses=";
+    hash = "sha256-YFMo+gufUEvHRnA9I98fGRXHcQjSTHY7DSRo90wcSHk=";
   };
 
-  cargoHash = "sha256-3tuejWMZlEAOgnBKEqZP2a72a8QP1yamfE/g2BJDEbg=";
+  cargoHash = "sha256-Gr/6Et+TlVBlDf++1z3YgzqRfIolHc5qT9BwtIkjnM4=";
 
   meta = {
     description = "Preprocessor for mdbook to support the inclusion of automatically numbered footnotes";
