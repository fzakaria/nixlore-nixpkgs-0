From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] vimPlugins.nvim-dap-view: 1.3.0 -> 1.4.0
Date: Thu, 10 Dec 2026 10:51:34 +0000
Message-ID: <600281.patch.6ac9b6f078cb@nixpkgs.nixlore.dev>
In-Reply-To: <600281@nixpkgs.nixlore.dev>
References: <600281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600281/commits/6ac9b6f078cb417fab18951cc6a9417941c0dd9c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/igorlfs/nvim-dap-view/releases/tag/v1.4.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 54c2e8ae0d62..a2b8f3f9c323 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -12982,12 +12982,12 @@ final: prev: {
 
   nvim-dap-view = buildVimPlugin {
     pname = "nvim-dap-view";
-    version = "1.3.0";
+    version = "1.4.0";
     src = fetchFromGitHub {
       owner = "igorlfs";
       repo = "nvim-dap-view";
-      tag = "v1.3.0";
-      hash = "sha256-/VpjHaGswzPontYuPsik4NS+r/cMAp+madJJCk+lzn8=";
+      tag = "v1.4.0";
+      hash = "sha256-vgL6Jb+MZOst8Ur5qtsOGjFlGFOtGACfM8nxoTKYflM=";
     };
     meta.homepage = "https://github.com/igorlfs/nvim-dap-view/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
