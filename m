From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.zig-vim: 2025-11-15 -> 0-unstable-2025-11-28
Date: Mon, 01 Dec 2025 01:03:35 +0000
Message-ID: <466697.patch.5571ac094ab2@nixpkgs.nixlore.dev>
In-Reply-To: <466697@nixpkgs.nixlore.dev>
References: <466697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466697/commits/5571ac094ab29c1b1d8ba008a3fdacec65e6796c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/zig-vim/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/zig-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/zig-vim/default.nix
index 68cb1095ec77..ceea25c95f3d 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/zig-vim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/zig-vim/default.nix
@@ -6,14 +6,14 @@
 }:
 vimUtils.buildVimPlugin {
   pname = "zig.vim";
-  version = "2025-11-15";
+  version = "0-unstable-2025-11-28";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "ziglang";
     repo = "zig.vim";
-    rev = "1a1112eec20e28c832a06ddb1d0060f6ce652372";
-    hash = "sha256-9SsDDVSFLu1RY3u8dlbcQWAKUe26L0Gc7mtyNY8v8H8=";
+    rev = "8ff80c24a2ff8fd9edd4a92c2f5793e921043cd6";
+    hash = "sha256-VhEObsEYN/7o+U48MIywhPoYMHemXnKplX+zOrRHuxM=";
   };
 
   passthru.updateScript = nix-update-script {
