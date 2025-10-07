From: "SebastianStork" <sebastian.stork@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trilium-desktop: Fix homepage link
Date: Tue, 07 Oct 2025 20:19:22 +0000
Message-ID: <449639.patch.f2470c3ba4c7@nixpkgs.nixlore.dev>
In-Reply-To: <449639@nixpkgs.nixlore.dev>
References: <449639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449639/commits/f2470c3ba4c70b3adde78c8651268e836c9a8777
X-GitHub-Login: SebastianStork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trilium-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trilium-desktop/package.nix b/pkgs/by-name/tr/trilium-desktop/package.nix
index 700dd21822a5..67f96d4bbd68 100644
--- a/pkgs/by-name/tr/trilium-desktop/package.nix
+++ b/pkgs/by-name/tr/trilium-desktop/package.nix
@@ -42,7 +42,7 @@ let
 
   meta = {
     description = "Hierarchical note taking application with focus on building large personal knowledge bases";
-    homepage = "https://github.com/TriliumNext/Notes";
+    homepage = "https://triliumnotes.org/";
     license = lib.licenses.agpl3Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [
