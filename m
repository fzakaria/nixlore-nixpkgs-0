From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] xpra-html5: fix homepage and remove downloadPage
Date: Fri, 25 Sep 2026 22:33:58 +0000
Message-ID: <566989.patch.242d7ddd78bc@nixpkgs.nixlore.dev>
In-Reply-To: <566989@nixpkgs.nixlore.dev>
References: <566989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566989/commits/242d7ddd78bc97605811a374063527f765b00b82
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpra-html5/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/xp/xpra-html5/package.nix b/pkgs/by-name/xp/xpra-html5/package.nix
index 0d74efbfeabd..3fda3d96c67f 100644
--- a/pkgs/by-name/xp/xpra-html5/package.nix
+++ b/pkgs/by-name/xp/xpra-html5/package.nix
@@ -31,8 +31,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
-    homepage = "https://xpra.org/";
-    downloadPage = "https://xpra.org/src/";
+    homepage = "https://github.com/Xpra-org/xpra-html5";
     description = "HTML5 client for Xpra";
     changelog = "https://github.com/Xpra-org/xpra-html5/releases/tag/v${finalAttrs.version}";
     platforms = lib.platforms.linux;
