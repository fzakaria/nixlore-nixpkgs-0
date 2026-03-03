From: "Jean-Francois Chevrette" <jfchevrette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-python.python: remove jfchevrette from maintainers
Date: Tue, 03 Mar 2026 14:10:07 +0000
Message-ID: <496227.patch.e26b6cfffcd8@nixpkgs.nixlore.dev>
In-Reply-To: <496227@nixpkgs.nixlore.dev>
References: <496227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496227/commits/e26b6cfffcd8fd29a4c4738a6d03528539d21ac2
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/ms-python.python/default.nix       | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
index fc884715cd9e..3d70af383130 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
@@ -80,7 +80,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
     platforms = builtins.attrNames supported;
     maintainers = [
       lib.maintainers.jraygauthier
-      lib.maintainers.jfchevrette
     ];
   };
 }
