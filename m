From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.wgsl-analyzer.wgsl-analyzer: 0.11.486 -> 0.11.539
Date: Mon, 09 Nov 2026 09:34:19 +0000
Message-ID: <585336.patch.6a9491f32c5f@nixpkgs.nixlore.dev>
In-Reply-To: <585336@nixpkgs.nixlore.dev>
References: <585336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585336/commits/6a9491f32c5fe5ee0cea5f55ff9eccfdeb9545bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/wgsl-analyzer.wgsl-analyzer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/wgsl-analyzer.wgsl-analyzer/default.nix b/pkgs/applications/editors/vscode/extensions/wgsl-analyzer.wgsl-analyzer/default.nix
index 80d8df3d10dc..21e5d9f759f5 100644
--- a/pkgs/applications/editors/vscode/extensions/wgsl-analyzer.wgsl-analyzer/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/wgsl-analyzer.wgsl-analyzer/default.nix
@@ -10,8 +10,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "wgsl-analyzer";
     publisher = "wgsl-analyzer";
-    version = "0.11.486";
-    hash = "sha256-6183Uu+y3ucijaEVEKgLxAzh3ytjye7/hTBlL9aatyU=";
+    version = "0.11.539";
+    hash = "sha256-0vS5UdARPbfwaTBg5M020/0OICm64x36U3lOqMvIjiU=";
   };
 
   nativeBuildInputs = [
