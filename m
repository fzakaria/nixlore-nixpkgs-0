From: "SebastianStork" <sebastian.stork@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trilium-server: Fix homepage link
Date: Tue, 07 Oct 2025 20:19:21 +0000
Message-ID: <449639.patch.ac36e2797bae@nixpkgs.nixlore.dev>
In-Reply-To: <449639@nixpkgs.nixlore.dev>
References: <449639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449639/commits/ac36e2797bae2b753d45b2d5e6d8dd6a6b789d50
X-GitHub-Login: SebastianStork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trilium-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trilium-server/package.nix b/pkgs/by-name/tr/trilium-server/package.nix
index c2e55a540071..fdd69d3c44ac 100644
--- a/pkgs/by-name/tr/trilium-server/package.nix
+++ b/pkgs/by-name/tr/trilium-server/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Hierarchical note taking application with focus on building large personal knowledge bases";
-    homepage = "https://github.com/TriliumNext/Notes";
+    homepage = "https://triliumnotes.org/";
     license = lib.licenses.agpl3Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [
