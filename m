From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.astro-build.astro-vscode: add frontear as maintainer
Date: Thu, 19 Nov 2026 20:29:03 +0000
Message-ID: <590583.patch.b8c3a3c66480@nixpkgs.nixlore.dev>
In-Reply-To: <590583@nixpkgs.nixlore.dev>
References: <590583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590583/commits/b8c3a3c66480dfdcb75de222d113f4be82327a0e
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/astro-build.astro-vscode/default.nix    | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/astro-build.astro-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/astro-build.astro-vscode/default.nix
index 71caba4cf388..fe7428943df9 100644
--- a/pkgs/applications/editors/vscode/extensions/astro-build.astro-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/astro-build.astro-vscode/default.nix
@@ -15,6 +15,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=astro-build.astro-vscode";
     homepage = "https://github.com/withastro/language-tools";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      frontear
+    ];
   };
 }
