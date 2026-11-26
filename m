From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-python.mypy-type-checker: 2026.6.0 -> 2026.8.0
Date: Thu, 26 Nov 2026 18:36:11 +0000
Message-ID: <593756.patch.6494c3130764@nixpkgs.nixlore.dev>
In-Reply-To: <593756@nixpkgs.nixlore.dev>
References: <593756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593756/commits/6494c3130764ca24bac646b961be0465ce015b90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ms-python.mypy-type-checker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.mypy-type-checker/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.mypy-type-checker/default.nix
index 18b76d350a86..0f860a99a3be 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.mypy-type-checker/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.mypy-type-checker/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     publisher = "ms-python";
     name = "mypy-type-checker";
-    version = "2026.6.0";
-    hash = "sha256-Sis9Tm5uWTyAIJnHvdh/dwOs580YprqDQ3XP8FhWvw0=";
+    version = "2026.8.0";
+    hash = "sha256-Iqo6DPDqqEtvfC3SYw446iH0KNlBy9eOTd1yMH63VUk=";
   };
 
   meta = {
