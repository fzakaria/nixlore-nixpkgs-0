From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.ssh: relax deps to fix build
Date: Wed, 04 Mar 2026 11:58:46 +0000
Message-ID: <496546.patch.318106847e46@nixpkgs.nixlore.dev>
In-Reply-To: <496546@nixpkgs.nixlore.dev>
References: <496546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496546/commits/318106847e4686196ea089d7f628813174fd7de2
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index d3dfb5f538f1..5176abb9c1bf 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -314,6 +314,7 @@
       oras
       oschmod
     ];
+    pythonRelaxDeps = true;
     meta = {
       maintainers = with lib.maintainers; [ gordon-bp ];
       changelog = "https://github.com/Azure/azure-cli-extensions/blob/ssh-${version}/src/ssh/HISTORY.md";
