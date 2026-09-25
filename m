From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] ultralist: fix homepage
Date: Fri, 25 Sep 2026 22:33:55 +0000
Message-ID: <566989.patch.03642a2a1862@nixpkgs.nixlore.dev>
In-Reply-To: <566989@nixpkgs.nixlore.dev>
References: <566989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566989/commits/03642a2a18628489fed20ffac01e68a3f78f565e
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ultralist/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ul/ultralist/package.nix b/pkgs/by-name/ul/ultralist/package.nix
index 229ddeaa293e..a25d01f3608e 100644
--- a/pkgs/by-name/ul/ultralist/package.nix
+++ b/pkgs/by-name/ul/ultralist/package.nix
@@ -19,7 +19,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Simple GTD-style todo list for the command line";
-    homepage = "https://ultralist.io";
+    homepage = "https://github.com/gammons/ultralist";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ uvnikita ];
     mainProgram = "ultralist";
