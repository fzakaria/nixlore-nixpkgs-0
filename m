From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.sysdig.sysdig-vscode-ext: 0.2.14 -> 0.2.17
Date: Sun, 05 Jul 2026 17:00:00 +0000
Message-ID: <538726.patch.b27b6ac05ca5@nixpkgs.nixlore.dev>
In-Reply-To: <538726@nixpkgs.nixlore.dev>
References: <538726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538726/commits/b27b6ac05ca5a70d3e9a8124c296f5ab56983748
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/sysdig.sysdig-vscode-ext/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/sysdig.sysdig-vscode-ext/default.nix b/pkgs/applications/editors/vscode/extensions/sysdig.sysdig-vscode-ext/default.nix
index a9d4c460e5c9..f1a77d0952be 100644
--- a/pkgs/applications/editors/vscode/extensions/sysdig.sysdig-vscode-ext/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/sysdig.sysdig-vscode-ext/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "sysdig-vscode-ext";
     publisher = "sysdig";
-    version = "0.2.14";
-    hash = "sha256-b4e5Qgk8YfI1nAB8yrM5k0svgebgZSucXRktkK0EItk=";
+    version = "0.2.17";
+    hash = "sha256-8qYDp6IcUvlFdCPmMozHVocsgGqK8b2+tve1wBO3bhU=";
   };
 
   meta = {
