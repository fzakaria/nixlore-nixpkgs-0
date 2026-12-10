From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.redhat.vscode-xml: 0.29.3 -> 0.30.0
Date: Thu, 10 Dec 2026 04:57:11 +0000
Message-ID: <600164.patch.1112e015bb5a@nixpkgs.nixlore.dev>
In-Reply-To: <600164@nixpkgs.nixlore.dev>
References: <600164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600164/commits/1112e015bb5aa58c2013df2661fb172b999159c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/redhat.vscode-xml/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/redhat.vscode-xml/default.nix b/pkgs/applications/editors/vscode/extensions/redhat.vscode-xml/default.nix
index 36d9efb85f29..8af1b23b3a93 100644
--- a/pkgs/applications/editors/vscode/extensions/redhat.vscode-xml/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/redhat.vscode-xml/default.nix
@@ -11,22 +11,22 @@ vscode-utils.buildVscodeMarketplaceExtension {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-cP/oFn19CZ/G3kjdHNZGqXvoDE1qUtg6xrg/2MO14Lo=";
+          hash = "sha256-gtvQdWmaPlfWQbWpodK2X7Z+dCzvK7N9dE4qpjeFpGo=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-o3u7wu04JL1ezyYn7tleuXXqLQbFKLjygiZTA5rv92U=";
+          hash = "sha256-SBw1+qjZYPE0J8FZwn2sHiRhMlR52nLU1+MLAkW06c4=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-XYdwVoDqK+88ZYUm6APyamFNx6XlYjy0R4CIhSMuRmU=";
+          hash = "sha256-x3a0/JKAu8Fev03gW5w7beN7PWW3BLefZVegiVySwEE=";
         };
       };
     in
     {
       publisher = "redhat";
       name = "vscode-xml";
-      version = "0.29.3";
+      version = "0.30.0";
     }
     // sources.${stdenvNoCC.hostPlatform.system} or { };
 
