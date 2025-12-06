From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.sonarlint-nvim: 0-unstable-2025-10-04 -> 0-unstable-2025-12-01
Date: Sat, 06 Dec 2025 11:43:45 +0000
Message-ID: <468386.patch.f566a7b1dcec@nixpkgs.nixlore.dev>
In-Reply-To: <468386@nixpkgs.nixlore.dev>
References: <468386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468386/commits/f566a7b1dcecd5f098a4eb91a356c56cb6d2efde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/sonarlint-nvim/default.nix    | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/sonarlint-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/sonarlint-nvim/default.nix
index 29a21b5c326e..75356463fa44 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/sonarlint-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/sonarlint-nvim/default.nix
@@ -6,13 +6,13 @@
 }:
 vimUtils.buildVimPlugin {
   pname = "sonarlint.nvim";
-  version = "0-unstable-2025-10-04";
+  version = "0-unstable-2025-12-01";
 
   src = fetchFromGitLab {
     owner = "schrieveslaach";
     repo = "sonarlint.nvim";
-    rev = "1d49a469265e271f02b6efcf09c215e4560bd5fa";
-    hash = "sha256-1eUwgHvegULo33xVjvV3b90fSlJ8Ax10iDCZE4IPo58=";
+    rev = "36f4fcee5b0cd3ddae1aa10225ddf40100dbb6a4";
+    hash = "sha256-UhCb7Glxsd/byGRQ6eLK0dAQHNuShWzJMCxM+RkhFyw=";
   };
 
   passthru.updateScript = nix-update-script {
