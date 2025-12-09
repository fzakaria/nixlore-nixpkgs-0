From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.sysdig.sysdig-vscode-ext: 0.2.12 -> 0.2.14
Date: Tue, 09 Dec 2025 03:04:05 +0000
Message-ID: <469160.patch.70ed89e5e2ac@nixpkgs.nixlore.dev>
In-Reply-To: <469160@nixpkgs.nixlore.dev>
References: <469160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469160/commits/70ed89e5e2acaf5c5a8b68e7502b243ce330fa6c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/sysdig.sysdig-vscode-ext/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/sysdig.sysdig-vscode-ext/default.nix b/pkgs/applications/editors/vscode/extensions/sysdig.sysdig-vscode-ext/default.nix
index be85f260a9b5..a9d4c460e5c9 100644
--- a/pkgs/applications/editors/vscode/extensions/sysdig.sysdig-vscode-ext/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/sysdig.sysdig-vscode-ext/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "sysdig-vscode-ext";
     publisher = "sysdig";
-    version = "0.2.12";
-    hash = "sha256-3sn1YQHOZW/SigV6eyubPJoQbTwqNNwlsXIEmevs2zc=";
+    version = "0.2.14";
+    hash = "sha256-b4e5Qgk8YfI1nAB8yrM5k0svgebgZSucXRktkK0EItk=";
   };
 
   meta = {
