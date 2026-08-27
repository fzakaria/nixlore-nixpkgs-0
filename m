From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.charliermarsh.ruff: 2026.72.0 -> 2026.74.0
Date: Thu, 27 Aug 2026 19:42:29 +0000
Message-ID: <557143.patch.a5f4f1b2b0e6@nixpkgs.nixlore.dev>
In-Reply-To: <557143@nixpkgs.nixlore.dev>
References: <557143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557143/commits/a5f4f1b2b0e6e5a96f0e4d84e47b551d64bb86b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/charliermarsh.ruff/default.nix      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix b/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
index a1366073aa9a..e1ea11bc2567 100644
--- a/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
@@ -12,22 +12,22 @@ vscode-utils.buildVscodeMarketplaceExtension {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-brdR9U8LQ0UKTjKez5navXFNO14XBzVw2a+F7/GQP28=";
+          hash = "sha256-19D0nudX3NWF8dtkfkbXctb/BtPr4VuIVGXLBcg9JzQ=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-SOxQMrTizhJKc7I6w64XY1BNqsPkWBZK69L6+GU6YXo=";
+          hash = "sha256-UjN7d+druhqvKHhWjcIinrhwJ+XkL3FiM9ie8tSyVRY=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-rAYGc/1g8NFAmsEEvVI9SoXP3+4xVjzd3sdQeSkXT/w=";
+          hash = "sha256-aaC/E20xqK4AmYMRJlbMC3QyBJYo6yzL7z9n1GAvaxA=";
         };
       };
     in
     {
       name = "ruff";
       publisher = "charliermarsh";
-      version = "2026.72.0";
+      version = "2026.74.0";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
