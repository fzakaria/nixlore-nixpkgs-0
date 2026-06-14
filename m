From: "Michael Wang" <41721295+zwang20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trilium-server: Update homepage URL
Date: Sun, 14 Jun 2026 10:40:30 +0000
Message-ID: <531609.patch.4abaf64df2de@nixpkgs.nixlore.dev>
In-Reply-To: <531609@nixpkgs.nixlore.dev>
References: <531609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531609/commits/4abaf64df2de93c1e03a8926f142c45dc67742e9
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trilium-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trilium-server/package.nix b/pkgs/by-name/tr/trilium-server/package.nix
index f769724efc76..02b27fca73c2 100644
--- a/pkgs/by-name/tr/trilium-server/package.nix
+++ b/pkgs/by-name/tr/trilium-server/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Hierarchical note taking application with focus on building large personal knowledge bases";
-    homepage = "https://github.com/TriliumNext/Notes";
+    homepage = "https://github.com/TriliumNext/Trilium";
     license = lib.licenses.agpl3Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [
