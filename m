From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] clipse: add maintainer magicquark
Date: Sat, 06 Jun 2026 00:51:52 +0000
Message-ID: <528630.patch.d3624302abbb@nixpkgs.nixlore.dev>
In-Reply-To: <528630@nixpkgs.nixlore.dev>
References: <528630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528630/commits/d3624302abbbd62633e75454599ad40b6a4136f0
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipse/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
index d1c48bdd7a5a..004bb1840fc4 100644
--- a/pkgs/by-name/cl/clipse/package.nix
+++ b/pkgs/by-name/cl/clipse/package.nix
@@ -73,6 +73,9 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/savedra1/clipse";
     license = lib.licenses.mit;
     mainProgram = "clipse";
-    maintainers = [ lib.maintainers.savedra1 ];
+    maintainers = with lib.maintainers; [
+      magicquark
+      savedra1
+    ];
   };
 })
