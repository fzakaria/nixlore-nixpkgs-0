From: "Mix" <32300164+mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] powertop-macos: add mnixry as maintainer
Date: Mon, 03 Aug 2026 13:02:08 +0000
Message-ID: <548810.patch.ce27fdfe52ef@nixpkgs.nixlore.dev>
In-Reply-To: <548810@nixpkgs.nixlore.dev>
References: <548810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548810/commits/ce27fdfe52ef930cb5e20e6ccd0a2ac59c42e266
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powertop-macos/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/powertop-macos/package.nix b/pkgs/by-name/po/powertop-macos/package.nix
index 8afec4ad9362..bc763dd2fc88 100644
--- a/pkgs/by-name/po/powertop-macos/package.nix
+++ b/pkgs/by-name/po/powertop-macos/package.nix
@@ -53,7 +53,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Menu bar app for monitoring MacBook power usage";
     homepage = "https://github.com/kDolphin/PowerTop";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ mnixry ];
     mainProgram = "powertop-macos";
     platforms = [ "aarch64-darwin" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
