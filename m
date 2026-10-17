From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.mads-hartmann.bash-ide-vscode: 1.43.0 -> 1.43.2
Date: Sat, 17 Oct 2026 20:38:28 +0000
Message-ID: <575391.patch.84dc415e035b@nixpkgs.nixlore.dev>
In-Reply-To: <575391@nixpkgs.nixlore.dev>
References: <575391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575391/commits/84dc415e035b2a95371193b13d249a8de96e2be0
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../extensions/mads-hartmann.bash-ide-vscode/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/mads-hartmann.bash-ide-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/mads-hartmann.bash-ide-vscode/default.nix
index 16f7181bfae9..9fb276fbc038 100644
--- a/pkgs/applications/editors/vscode/extensions/mads-hartmann.bash-ide-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/mads-hartmann.bash-ide-vscode/default.nix
@@ -11,8 +11,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     publisher = "mads-hartmann";
     name = "bash-ide-vscode";
-    version = "1.43.0";
-    hash = "sha256-IpJCzoYZ+L39HqBts487E00RfVnZhLa9wUYs2FIV9pQ=";
+    version = "1.43.2";
+    hash = "sha256-dNSkfsp3o3ErFQrQjtoU9B8d9fz3tcyB5gSwt3S36F0=";
   };
   nativeBuildInputs = [
     jq
