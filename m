From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.cmp-async-path: 0-unstable-2026-01-05 -> 0-unstable-2026-01-09
Date: Mon, 12 Jan 2026 06:45:55 +0000
Message-ID: <479256.patch.fdae13db0ffe@nixpkgs.nixlore.dev>
In-Reply-To: <479256@nixpkgs.nixlore.dev>
References: <479256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479256/commits/fdae13db0ffe71f9dcb7f51f5a6a7ec17ebdd173
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/cmp-async-path/default.nix    | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cmp-async-path/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cmp-async-path/default.nix
index 663717cce39a..be06a8fb9b08 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/cmp-async-path/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cmp-async-path/default.nix
@@ -7,14 +7,14 @@
 }:
 vimUtils.buildVimPlugin {
   pname = "cmp-async-path";
-  version = "0-unstable-2026-01-05";
+  version = "0-unstable-2026-01-09";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "FelipeLema";
     repo = "cmp-async-path";
-    rev = "a14d3a9c7f303551a0b8c64a0e4e6527ce39a8a2";
-    hash = "sha256-QOa2Oke3p5wGhTJ4TjcgTUphb0OdDUwmw8MiYp2LkhA=";
+    rev = "9c2374deb32c2bec8b27e928c6f57090e9a875d2";
+    hash = "sha256-obi3c5dRfPhYsNJk33lCwTtXWuwOyzEqKOpUk3z7Bxk=";
   };
 
   checkInputs = [ vimPlugins.nvim-cmp ];
