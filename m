From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fishPlugins.fishtape: remove euxane from its maintainers
Date: Sat, 28 Nov 2026 21:08:06 +0000
Message-ID: <594717.patch.22087f524816@nixpkgs.nixlore.dev>
In-Reply-To: <594717@nixpkgs.nixlore.dev>
References: <594717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594717/commits/22087f5248160c64361119c4a834789e147fcc29
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/fishtape.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/fishtape.nix b/pkgs/shells/fish/plugins/fishtape.nix
index 33266f0f317a..98dd3a1f85f7 100644
--- a/pkgs/shells/fish/plugins/fishtape.nix
+++ b/pkgs/shells/fish/plugins/fishtape.nix
@@ -30,6 +30,6 @@ buildFishPlugin (finalAttrs: {
     description = "TAP-based test runner for Fish";
     homepage = "https://github.com/jorgebucaran/fishtape";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ euxane ];
+    maintainers = [ ];
   };
 })
