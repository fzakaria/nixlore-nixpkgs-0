From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] vimPlugins.nvim-dap-lldb: 2.0.1-unstable-2026-09-08 -> 2.1.0
Date: Tue, 10 Nov 2026 21:58:29 +0000
Message-ID: <586430.patch.ead083c370ed@nixpkgs.nixlore.dev>
In-Reply-To: <586430@nixpkgs.nixlore.dev>
References: <586430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586430/commits/ead083c370ed0f44793d12274c580f7adcf27001
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index fe7ccfc19803..e9277ba89c35 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -12913,12 +12913,12 @@ final: prev: {
 
   nvim-dap-lldb = buildVimPlugin {
     pname = "nvim-dap-lldb";
-    version = "2.0.1-unstable-2026-09-08";
+    version = "2.1.0";
     src = fetchFromGitHub {
       owner = "julianolf";
       repo = "nvim-dap-lldb";
-      rev = "4725dd751ac7403b9f8c748776f7d9555394675d";
-      hash = "sha256-OKYWSdJSmoYlYKjHs6WSxE734iSZosGsI/hhyDsKsFA=";
+      tag = "v2.1.0";
+      hash = "sha256-xVzFmT3d+TUF8mBfyOls/UeBSXcEV2vhD7MXRVw/9i0=";
     };
     meta.homepage = "https://github.com/julianolf/nvim-dap-lldb/";
     meta.license = getLicenseFromSpdxId "MIT";
