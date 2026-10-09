From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-python.python: 2026.4.0 -> 2026.10.0
Date: Fri, 09 Oct 2026 21:34:05 +0000
Message-ID: <572257.patch.34f88263784d@nixpkgs.nixlore.dev>
In-Reply-To: <572257@nixpkgs.nixlore.dev>
References: <572257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572257/commits/34f88263784d57770fd40f857b6f064a85cac456
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ms-python.python/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
index 4c95c0174df3..d88989b0b40d 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
@@ -15,15 +15,15 @@
 let
   supported = {
     x86_64-linux = {
-      hash = "sha256-HQfmDV6rJX6l1pGybe8//2QrTSwE+rlEJOi4/iW69lY=";
+      hash = "sha256-moTecxtiLuRA4L2XmWX2p1d6+ki+psPUJX2IZe/HR4A=";
       arch = "linux-x64";
     };
     aarch64-linux = {
-      hash = "sha256-v7fatW/LMJ8CeSRrE/5b7dLqOrhNhwzUySUxtAMuBUE=";
+      hash = "sha256-IYRyvDR4HCCcK1TpUNPZ7GjHelefPBi0xPHJlG14uDg=";
       arch = "linux-arm64";
     };
     aarch64-darwin = {
-      hash = "sha256-XntiQmvagiSWcfVIp13CDq2RTZ4NhKOzf4QmecZjMIs=";
+      hash = "sha256-HA3Fo+p4Y9y2ZzMY2OL1d/G8yDmRRm+hizKGI+V2qC8=";
       arch = "darwin-arm64";
     };
   };
@@ -37,7 +37,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = base // {
     name = "python";
     publisher = "ms-python";
-    version = "2026.4.0";
+    version = "2026.10.0";
   };
 
   buildInputs = [ icu ];
