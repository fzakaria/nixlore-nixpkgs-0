From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.ms-python.debugpy: format with treefmt
Date: Tue, 10 Nov 2026 01:27:29 +0000
Message-ID: <585834.patch.eb984474b749@nixpkgs.nixlore.dev>
In-Reply-To: <585834@nixpkgs.nixlore.dev>
References: <585834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585834/commits/eb984474b7494e54dd924d84e124b039c7d2f931
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ms-python.debugpy/default.nix       | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.debugpy/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.debugpy/default.nix
index af7dcba7cbf4..baa95522246b 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.debugpy/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.debugpy/default.nix
@@ -21,9 +21,11 @@ let
     };
   };
 
-  base = sources.${stdenv.hostPlatform.system}
-    or (throw "Unsupported platform ${stdenv.hostPlatform.system}");
-in vscode-utils.buildVscodeMarketplaceExtension {
+  base =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported platform ${stdenv.hostPlatform.system}");
+in
+vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = base // {
     name = "debugpy";
     publisher = "ms-python";
