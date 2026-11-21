From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.docker.docker: 0.18.0 -> 0.19.1
Date: Sat, 21 Nov 2026 13:03:16 +0000
Message-ID: <591290.patch.c62a91be3b75@nixpkgs.nixlore.dev>
In-Reply-To: <591290@nixpkgs.nixlore.dev>
References: <591290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591290/commits/c62a91be3b75519fb1bfbd3ae18036848fa01b64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/docker.docker/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/docker.docker/default.nix b/pkgs/applications/editors/vscode/extensions/docker.docker/default.nix
index 2abc84aba7d9..9b34462f3fdb 100644
--- a/pkgs/applications/editors/vscode/extensions/docker.docker/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/docker.docker/default.nix
@@ -7,15 +7,15 @@
 let
   supported = {
     x86_64-linux = {
-      hash = "sha256-jfjd2V7IJ4GQlz/pXmrY/LlBjQ2qtlsQV4ZRD8RiWTg=";
+      hash = "sha256-VJspJ2jj/ppm44UN1XMlFDZ792PM5IZLYhqPchpvRrc=";
       arch = "linux-x64";
     };
     aarch64-linux = {
-      hash = "sha256-ugluaghNNZ/VrQORVIhc0Fuv3rHo++LO3Uwg2ujmsQc=";
+      hash = "sha256-8aj3ux8lT+gjVhL30dYsPStmfWgI5nJWEtew3YDgyRo=";
       arch = "linux-arm64";
     };
     aarch64-darwin = {
-      hash = "sha256-6NhhAhE+r3m5tY1eR8ibKeMivmCqPooAt2rkWjWkv2w=";
+      hash = "sha256-tzCpJYJMEG5CP7xfqYkW8pm/Xiqpt3gJ42zA6N0mch0=";
       arch = "darwin-arm64";
     };
   };
@@ -29,7 +29,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = base // {
     publisher = "docker";
     name = "docker";
-    version = "0.18.0";
+    version = "0.19.1";
   };
 
   meta = {
