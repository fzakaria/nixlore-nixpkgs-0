From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fishPlugins.pure: remove euxane from its maintainers
Date: Sat, 28 Nov 2026 22:33:11 +0000
Message-ID: <594756.patch.7f9a2efa8197@nixpkgs.nixlore.dev>
In-Reply-To: <594756@nixpkgs.nixlore.dev>
References: <594756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594756/commits/7f9a2efa81976d9748638d4de01f2576e55681f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0bfa76bd15d69973931f0b8c3e2d00bcb51f21c2)
---
 pkgs/shells/fish/plugins/pure.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/pure.nix b/pkgs/shells/fish/plugins/pure.nix
index 71e1d46c0740..3411061391af 100644
--- a/pkgs/shells/fish/plugins/pure.nix
+++ b/pkgs/shells/fish/plugins/pure.nix
@@ -32,6 +32,6 @@ buildFishPlugin (finalAttrs: {
     description = "Pretty, minimal and fast Fish prompt, ported from zsh";
     homepage = "https://github.com/pure-fish/pure";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ euxane ];
+    maintainers = [ ];
   };
 })
