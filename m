From: "Saad Nadeem" <saadndm.sn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins.blink-pairs: add saadndm as maintainer
Date: Wed, 22 Jul 2026 23:02:16 +0000
Message-ID: <544711.patch.537df83fd529@nixpkgs.nixlore.dev>
In-Reply-To: <544711@nixpkgs.nixlore.dev>
References: <544711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544711/commits/537df83fd529b4df90b1e53d77c23faef091f7c4
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/blink-pairs/default.nix        | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/blink-pairs/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/blink-pairs/default.nix
index e5bd0c366c31..501032aa5e71 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/blink-pairs/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/blink-pairs/default.nix
@@ -71,6 +71,9 @@ vimUtils.buildVimPlugin {
     homepage = "https://github.com/Saghen/blink.pairs";
     changelog = "https://github.com/Saghen/blink.pairs/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ isabelroses ];
+    maintainers = with lib.maintainers; [
+      isabelroses
+      saadndm
+    ];
   };
 }
