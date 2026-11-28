From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fishPlugins.pure: remove euxane from its maintainers
Date: Sat, 28 Nov 2026 21:08:03 +0000
Message-ID: <594717.patch.0bfa76bd15d6@nixpkgs.nixlore.dev>
In-Reply-To: <594717@nixpkgs.nixlore.dev>
References: <594717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594717/commits/0bfa76bd15d69973931f0b8c3e2d00bcb51f21c2
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
