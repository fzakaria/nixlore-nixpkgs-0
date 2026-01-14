From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPluginsUpdater: change 'format = "other"' to 'pyproject = false'
Date: Wed, 14 Jan 2026 00:22:22 +0000
Message-ID: <479880.patch.d9c920a2d96e@nixpkgs.nixlore.dev>
In-Reply-To: <479880@nixpkgs.nixlore.dev>
References: <479880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479880/commits/d9c920a2d96ed37a26880c9cd5de5814568aac1f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/utils/updater.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/updater.nix b/pkgs/applications/editors/vim/plugins/utils/updater.nix
index 369b1b79e9b6..de950ab70b48 100644
--- a/pkgs/applications/editors/vim/plugins/utils/updater.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/updater.nix
@@ -16,7 +16,7 @@ buildPythonApplication {
   pname = "vim-plugins-updater";
   version = "0.1";
 
-  format = "other";
+  pyproject = false;
 
   nativeBuildInputs = [
     makeWrapper
