From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] swift-quit: fix homepage
Date: Sat, 26 Sep 2026 10:20:30 +0000
Message-ID: <567133.patch.87c8c61efed4@nixpkgs.nixlore.dev>
In-Reply-To: <567133@nixpkgs.nixlore.dev>
References: <567133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567133/commits/87c8c61efed4f19cdd09c4e0e826571f5c3d39b9
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swift-quit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swift-quit/package.nix b/pkgs/by-name/sw/swift-quit/package.nix
index d66cad90aa6e..cf694d6207a3 100644
--- a/pkgs/by-name/sw/swift-quit/package.nix
+++ b/pkgs/by-name/sw/swift-quit/package.nix
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Automatic quitting of macOS apps when closing their windows";
-    homepage = "https://swiftquit.com/";
+    homepage = "https://github.com/onebadidea/swiftquit";
     license = lib.licenses.gpl3;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ Enzime ];
