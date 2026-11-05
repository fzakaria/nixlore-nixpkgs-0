From: "assembledev" <299203145+assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deltachat-desktop: fix StartupWMClass
Date: Thu, 05 Nov 2026 07:18:38 +0000
Message-ID: <583492.patch.7f6a0b3d946a@nixpkgs.nixlore.dev>
In-Reply-To: <583492@nixpkgs.nixlore.dev>
References: <583492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583492/commits/7f6a0b3d946a1cf961e9ef39082031acb92f38d2
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deltachat-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deltachat-desktop/package.nix b/pkgs/by-name/de/deltachat-desktop/package.nix
index 5da84dce5615..9806a683ccea 100644
--- a/pkgs/by-name/de/deltachat-desktop/package.nix
+++ b/pkgs/by-name/de/deltachat-desktop/package.nix
@@ -135,7 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
       "InstantMessaging"
       "Chat"
     ];
-    startupWMClass = "DeltaChat";
+    startupWMClass = "deltachat-desktop";
     mimeTypes = [
       "application/x-webxdc"
       "x-scheme-handler/openpgp4fpr"
