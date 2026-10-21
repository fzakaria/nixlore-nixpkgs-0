From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.sumneko.lua: 3.19.1 -> 3.19.2
Date: Wed, 21 Oct 2026 02:17:08 +0000
Message-ID: <576648.patch.89036e4cbdd5@nixpkgs.nixlore.dev>
In-Reply-To: <576648@nixpkgs.nixlore.dev>
References: <576648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576648/commits/89036e4cbdd53ebbe12ceb85f6a27505a25a3644
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/sumneko.lua/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/sumneko.lua/default.nix b/pkgs/applications/editors/vscode/extensions/sumneko.lua/default.nix
index a6fc7d95ed52..940be46f52ce 100644
--- a/pkgs/applications/editors/vscode/extensions/sumneko.lua/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/sumneko.lua/default.nix
@@ -8,8 +8,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "lua";
     publisher = "sumneko";
-    version = "3.19.1";
-    hash = "sha256-Hb9gTIzCjZKYFz5pW3IWo/09Utt1vE6MuCQqwyDYZsQ=";
+    version = "3.19.2";
+    hash = "sha256-0a4Ls6Lk1YL7la6o0WuVcVxlj1/XbfK/quROA2wJvtk=";
   };
 
   # Running chmod in runtime will lock up extension
