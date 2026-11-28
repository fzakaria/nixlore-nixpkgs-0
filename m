From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fishPlugins.fishtape: remove euxane from its maintainers
Date: Sat, 28 Nov 2026 22:33:14 +0000
Message-ID: <594756.patch.a811a6299fa9@nixpkgs.nixlore.dev>
In-Reply-To: <594756@nixpkgs.nixlore.dev>
References: <594756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594756/commits/a811a6299fa942b309b04b41c487d3f993b7fec0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 22087f5248160c64361119c4a834789e147fcc29)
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
