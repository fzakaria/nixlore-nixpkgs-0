From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.avante-nvim: release-v0.1 -> 0.1.2-unstable-2026-06-24
Date: Fri, 03 Jul 2026 08:27:35 +0000
Message-ID: <538056.patch.4e0cee470202@nixpkgs.nixlore.dev>
In-Reply-To: <538056@nixpkgs.nixlore.dev>
References: <538056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538056/commits/4e0cee4702029643ece90e2a74664d59f0d27eff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/avante-nvim/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
index f5b77015390c..800b959a7cb8 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
@@ -12,12 +12,12 @@
   perl,
 }:
 let
-  version = "release-v0.1";
+  version = "0.1.2-unstable-2026-06-24";
   src = fetchFromGitHub {
     owner = "yetone";
     repo = "avante.nvim";
-    rev = "2033b42ab72fb9f27b35769f9cb7a9f4f1993db4";
-    hash = "sha256-Ql/17DSHpBVbihUHssyZe3MGC5fgasbjgxdABp8xk24=";
+    rev = "90a0e77c63251c367935caeaa0070670522c960b";
+    hash = "sha256-sNCQ/0Gn9dLTp2PA67KMZW/ytj/YNUoZTNqyPXVhcN8=";
   };
   avante-nvim-lib = rustPlatform.buildRustPackage {
     pname = "avante-nvim-lib";
