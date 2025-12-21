From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.zig-vim: 0-unstable-2025-11-28 -> 0-unstable-2025-12-07
Date: Sun, 21 Dec 2025 00:46:33 +0000
Message-ID: <472845.patch.a0c76d6788cd@nixpkgs.nixlore.dev>
In-Reply-To: <472845@nixpkgs.nixlore.dev>
References: <472845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472845/commits/a0c76d6788cd4325f097e2951cbb85792a0a94f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/zig-vim/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/zig-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/zig-vim/default.nix
index ceea25c95f3d..f984fa0e52ee 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/zig-vim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/zig-vim/default.nix
@@ -6,14 +6,14 @@
 }:
 vimUtils.buildVimPlugin {
   pname = "zig.vim";
-  version = "0-unstable-2025-11-28";
+  version = "0-unstable-2025-12-07";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "ziglang";
     repo = "zig.vim";
-    rev = "8ff80c24a2ff8fd9edd4a92c2f5793e921043cd6";
-    hash = "sha256-VhEObsEYN/7o+U48MIywhPoYMHemXnKplX+zOrRHuxM=";
+    rev = "74bdb43c9d5da8d6b715809b79f92ef8f711df8e";
+    hash = "sha256-RmrRgJ6YdExMwmua6nGv6W7DPP98k2URIaJTm+O4uR8=";
   };
 
   passthru.updateScript = nix-update-script {
