From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.mongodb.mongodb-vscode: 1.18.0 -> 1.18.3
Date: Thu, 26 Nov 2026 17:00:52 +0000
Message-ID: <593717.patch.0ecab39da8d8@nixpkgs.nixlore.dev>
In-Reply-To: <593717@nixpkgs.nixlore.dev>
References: <593717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593717/commits/0ecab39da8d881f1b2194f3cf71475e42f1cd9ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/mongodb.mongodb-vscode/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/mongodb.mongodb-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/mongodb.mongodb-vscode/default.nix
index 100a9518d624..029b1f034d09 100644
--- a/pkgs/applications/editors/vscode/extensions/mongodb.mongodb-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/mongodb.mongodb-vscode/default.nix
@@ -4,8 +4,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "mongodb-vscode";
     publisher = "mongodb";
-    version = "1.18.0";
-    hash = "sha256-ML44PSVZoW9aRyFVFd7IsRX2T9XQiqt0Tel9SutqErA=";
+    version = "1.18.3";
+    hash = "sha256-c0WCDZbYNaZgSaS1jYuz0FfaXZAFhkxd/sNETSKjzEc=";
   };
 
   meta = {
