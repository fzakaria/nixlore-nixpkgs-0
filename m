From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-dotnettools.csharp: 2.160.4 -> 11.10.7
Date: Sat, 05 Dec 2026 13:15:25 +0000
Message-ID: <597920.patch.646bf0d2c263@nixpkgs.nixlore.dev>
In-Reply-To: <597920@nixpkgs.nixlore.dev>
References: <597920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597920/commits/646bf0d2c263acec818c2fcda1f545b33da318dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ms-dotnettools.csharp/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix
index c607d0b79f2b..3ac44c12f0d2 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix
@@ -18,15 +18,15 @@ let
     {
       x86_64-linux = {
         arch = "linux-x64";
-        hash = "sha256-NnINb4ywaINKqNagJK6XampTqhBb3ztT/crNe0YV0fg=";
+        hash = "sha256-ZK76yJ3zrGmhKRYmYCLXl6poUa3B1NAnYemzjuKbuN8=";
       };
       aarch64-linux = {
         arch = "linux-arm64";
-        hash = "sha256-ejzWiDT7Ie3rWkfXHUEyIJGh7Tn/vwXAHRz7q7gwjD8=";
+        hash = "sha256-c+uPJnWcnjjaFYDh2hlZ45GxhPPc+7cCbZjfK3A9Sss=";
       };
       aarch64-darwin = {
         arch = "darwin-arm64";
-        hash = "sha256-LXAtSvfxEGxt7YHMl8S9imDIb6/Mfi7BsTamwnx9sGE=";
+        hash = "sha256-sBtDewb197Spa8oQlRPyZDZPu4aCj8zGXuTxd8aWj6s=";
       };
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}")
@@ -50,7 +50,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "csharp";
     publisher = "ms-dotnettools";
-    version = "2.160.4";
+    version = "11.10.7";
     inherit (extInfo) hash arch;
   };
 
