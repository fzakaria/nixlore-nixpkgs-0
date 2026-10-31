From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.charliermarsh.ruff: 2026.88.0 -> 2026.92.0
Date: Sat, 31 Oct 2026 21:24:17 +0000
Message-ID: <581544.patch.cb8ba758bfa4@nixpkgs.nixlore.dev>
In-Reply-To: <581544@nixpkgs.nixlore.dev>
References: <581544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581544/commits/cb8ba758bfa4d8bfd8449b6d092a1575418212ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/charliermarsh.ruff/default.nix      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix b/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
index 1ed4e876c16f..6af64b1f35e3 100644
--- a/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
@@ -12,22 +12,22 @@ vscode-utils.buildVscodeMarketplaceExtension {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-nFumCRoZZe2Qyq6XvFMbtMslndCkWzC0MSHTQlZ6MyY=";
+          hash = "sha256-sIAIYavJXyJayrl4QAN5jbhCZDf3gkrnmFStUcX9CEo=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-KVyK1nbpyjl2PhOIktR99GkyJkWwzlLNdUT5neVCvCw=";
+          hash = "sha256-5KDzZxB8qjl3L0mBRckigqCkfwWjcxUf//Cs5Bzbvvo=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-+rgs3o4FPEQheU5NZxjnihZsGqcq4gJh45RzfQlGLRA=";
+          hash = "sha256-ytvM3BlNsaoFG1nhnhvGTp9TRwb2cMxQOEWkUqIe1SI=";
         };
       };
     in
     {
       name = "ruff";
       publisher = "charliermarsh";
-      version = "2026.88.0";
+      version = "2026.92.0";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
