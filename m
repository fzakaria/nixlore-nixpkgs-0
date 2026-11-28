From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fishPlugins.fishtape_3: remove euxane from its maintainers
Date: Sat, 28 Nov 2026 21:08:05 +0000
Message-ID: <594717.patch.3167df5760f2@nixpkgs.nixlore.dev>
In-Reply-To: <594717@nixpkgs.nixlore.dev>
References: <594717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594717/commits/3167df5760f2850d54966247b7698c5fb723a20f
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/fishtape_3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/fishtape_3.nix b/pkgs/shells/fish/plugins/fishtape_3.nix
index cdad2a233e20..4bd21afc8e9f 100644
--- a/pkgs/shells/fish/plugins/fishtape_3.nix
+++ b/pkgs/shells/fish/plugins/fishtape_3.nix
@@ -23,6 +23,6 @@ buildFishPlugin (finalAttrs: {
     description = "100% pure-Fish test runner";
     homepage = "https://github.com/jorgebucaran/fishtape";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ euxane ];
+    maintainers = [ ];
   };
 })
