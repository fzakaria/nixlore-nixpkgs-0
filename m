From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.elijah-potter.harper: mark broken
Date: Fri, 12 Jun 2026 01:05:42 +0000
Message-ID: <530900.patch.73a58ec70c97@nixpkgs.nixlore.dev>
In-Reply-To: <530900@nixpkgs.nixlore.dev>
References: <530900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530900/commits/73a58ec70c9703a3eaf288f072b2414369a17c4a
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

until someone makes a proper fix
---
 .../editors/vscode/extensions/elijah-potter.harper/default.nix   | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix b/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
index 89d018488b56..197d363ed434 100644
--- a/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
@@ -34,5 +34,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
     homepage = "https://github.com/automattic/harper";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ MasterEvarior ];
+    broken = true; # the src hash is sometimes platform dependent and contains binaries we ought to devendor
   };
 }
