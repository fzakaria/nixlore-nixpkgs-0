From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-vscode.cpptools: 1.34.4 -> 1.35.6
Date: Thu, 12 Nov 2026 22:59:34 +0000
Message-ID: <587415.patch.5785b4b06c6f@nixpkgs.nixlore.dev>
In-Reply-To: <587415@nixpkgs.nixlore.dev>
References: <587415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587415/commits/5785b4b06c6fcbed8cb3987b31f43ea983dd43c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ms-vscode.cpptools/default.nix      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
index 9633b0fc7152..77a9f666a0b6 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
@@ -42,15 +42,15 @@ let
   isDarwin = stdenv.hostPlatform.isDarwin;
   supported = {
     x86_64-linux = {
-      hash = "sha256-og4lqDIo14VKViPEnwDDNzd4K/3eh0/v9Bf+LZtSwAI=";
+      hash = "sha256-hYBS0ckg+USN6+szaVK18to9HGhMRBfegZIW0AmUL94=";
       arch = "linux-x64";
     };
     aarch64-linux = {
-      hash = "sha256-m2ni6PnptPvNpPrzQvdWKkuUce9hBvAPlxbYCKgRdVg=";
+      hash = "sha256-NCIXuQ3mjWX4NIziy+qMg85CedawPipi+rX87NuYf0k=";
       arch = "linux-arm64";
     };
     aarch64-darwin = {
-      hash = "sha256-yiNgrk6+qnSqATx94D14OFlStIgHnF3NXiwL/AY9Yuo=";
+      hash = "sha256-NNKOx4gZvwhuRjtPPwGZwE5NLzifYyAFrqmZBgRezwo=";
       arch = "darwin-arm64";
     };
   };
@@ -63,7 +63,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = base // {
     name = "cpptools";
     publisher = "ms-vscode";
-    version = "1.34.4";
+    version = "1.35.6";
   };
 
   nativeBuildInputs = [
