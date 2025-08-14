From: "Jean Lucas" <jean@4ray.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.continue.continue: add flacks as maintainer
Date: Thu, 14 Aug 2025 14:22:20 +0000
Message-ID: <433690.patch.26ae6417113b@nixpkgs.nixlore.dev>
In-Reply-To: <433690@nixpkgs.nixlore.dev>
References: <433690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433690/commits/26ae6417113b646631e6bdf8d2fa57bf2a7adf06
X-GitHub-Login: flacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/continue.continue/default.nix  | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/continue.continue/default.nix b/pkgs/applications/editors/vscode/extensions/continue.continue/default.nix
index 6c22de22e2b2..0b57890a8729 100644
--- a/pkgs/applications/editors/vscode/extensions/continue.continue/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/continue.continue/default.nix
@@ -41,7 +41,10 @@ vscode-utils.buildVscodeMarketplaceExtension {
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=Continue.continue";
     homepage = "https://github.com/continuedev/continue";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.raroh73 ];
+    maintainers = with lib.maintainers; [
+      raroh73
+      flacks
+    ];
     platforms = [
       "x86_64-linux"
       "x86_64-darwin"
