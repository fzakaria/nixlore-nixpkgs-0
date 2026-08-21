From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.biomejs.biome: 2026.7.60717 -> 2026.8.190716
Date: Fri, 21 Aug 2026 23:06:52 +0000
Message-ID: <555230.patch.d3aacfd50df5@nixpkgs.nixlore.dev>
In-Reply-To: <555230@nixpkgs.nixlore.dev>
References: <555230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555230/commits/d3aacfd50df529047bcc5c923c6125aabcb97c74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/biomejs.biome/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix b/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
index a407bdb61ff4..9c0e1cddaf0f 100644
--- a/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
@@ -11,8 +11,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "biome";
     publisher = "biomejs";
-    version = "2026.7.60717";
-    hash = "sha256-GXvmC0vn3rImuGx7Jz5UdEijamH8+FN6Q43Z3KPbAbA=";
+    version = "2026.8.190716";
+    hash = "sha256-qd9/E1YkImondMzmRpjpO1uMvMAl30YFfi3rachDExs=";
   };
 
   postInstall = ''
