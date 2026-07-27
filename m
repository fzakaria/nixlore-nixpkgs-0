From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.difftastic-nvim: 0.0.9 -> 0.1.1
Date: Mon, 27 Jul 2026 03:05:54 +0000
Message-ID: <546150.patch.6e3ef72b9dba@nixpkgs.nixlore.dev>
In-Reply-To: <546150@nixpkgs.nixlore.dev>
References: <546150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546150/commits/6e3ef72b9dbaf916570f2c9cccb10cd68c16dbb5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/difftastic-nvim/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix
index f6b056b1391d..a00de04921b0 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix
@@ -8,12 +8,12 @@
   fetchFromGitHub,
 }:
 let
-  version = "0.0.9";
+  version = "0.1.1";
   src = fetchFromGitHub {
     owner = "clabby";
     repo = "difftastic.nvim";
-    rev = "6041ef0244b3fecf3b7f07de9af8cfbf8dbc4945";
-    hash = "sha256-23NGKhytF3OsLJgdrC51IH/sIGoqe/yBfmPsZKHOMSk=";
+    tag = "v${version}";
+    hash = "sha256-x5rm54LdloowVFPtNGs/N6dAqcVe3tHH7eJjPvxdqzk=";
   };
 
   difftastic-nvim-lib = rustPlatform.buildRustPackage {
