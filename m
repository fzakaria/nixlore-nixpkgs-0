From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-python.isort: 2026.6.0 -> 2026.8.0
Date: Wed, 11 Nov 2026 14:05:00 +0000
Message-ID: <586734.patch.92b2f7aa1608@nixpkgs.nixlore.dev>
In-Reply-To: <586734@nixpkgs.nixlore.dev>
References: <586734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586734/commits/92b2f7aa1608656722ac7749a1fcbc465a8a8a10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/ms-python.isort/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.isort/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.isort/default.nix
index a242dd42293e..abb527740b2f 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.isort/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.isort/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     publisher = "ms-python";
     name = "isort";
-    version = "2026.6.0";
-    hash = "sha256-bWkn9XPgHqYDOlT3W0kJvF7q1WnQblwhM9J2VecXjO0=";
+    version = "2026.8.0";
+    hash = "sha256-bYYQaUApD9DPI8RdLqgGXCe9f/RiKhCD2D/p95QFwdU=";
   };
   meta = {
     description = "Import sorting extension for Visual Studio Code using isort";
