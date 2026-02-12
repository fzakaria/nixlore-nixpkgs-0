From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.gplane.wasm-language-tools: 1.16.0 -> 1.18.1
Date: Thu, 12 Feb 2026 16:43:25 +0000
Message-ID: <489844.patch.44e805d6bce2@nixpkgs.nixlore.dev>
In-Reply-To: <489844@nixpkgs.nixlore.dev>
References: <489844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489844/commits/44e805d6bce29f0ff58d592b6d945fe15347946e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/gplane.wasm-language-tools/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix b/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix
index 5fe3da3cabb0..60466b42c641 100644
--- a/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix
@@ -8,8 +8,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     publisher = "gplane";
     name = "wasm-language-tools";
-    version = "1.16.0";
-    hash = "sha256-H2exVPaF8tYdpXBcooFi5bysp85OLOwxbKrB3HJes0Y=";
+    version = "1.18.1";
+    hash = "sha256-Tr8ovkMo6mdiS7gfrcZ9odNHCtuLm9R4ixSGf88gRdo=";
   };
 
   buildPhase = ''
