From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chatgpt: add moraxyc as maintainer
Date: Wed, 12 Aug 2026 02:09:01 +0000
Message-ID: <551713.patch.fee6cf80d971@nixpkgs.nixlore.dev>
In-Reply-To: <551713@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713/commits/fee6cf80d97193382a1a728f79f4817928ae374f
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatgpt/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index 17ddda9505e5..58caba99c55e 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -265,7 +265,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://developers.openai.com/codex/app";
     changelog = "https://learn.chatgpt.com/docs/changelog?type=codex-app";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ wattmto ];
+    maintainers = with lib.maintainers; [
+      wattmto
+      moraxyc
+    ];
     broken = stdenv.hostPlatform.isMusl;
     platforms = lib.attrNames finalAttrs.passthru.sources;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
