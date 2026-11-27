From: "DarkGuibrine" <me@darkgui.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] keyguard: add darkguibrine as maintainer
Date: Fri, 27 Nov 2026 11:59:33 +0000
Message-ID: <594072.patch.48e1144dd65c@nixpkgs.nixlore.dev>
In-Reply-To: <594072@nixpkgs.nixlore.dev>
References: <594072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594072/commits/48e1144dd65c2681bb13d02447b46aace229e97f
X-GitHub-Login: DarkGuibrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 pkgs/by-name/ke/keyguard/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 2699d3965ea8..109b0b1194ad 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/AChep/keyguard-app";
     mainProgram = "Keyguard";
     license = lib.licenses.unfree;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ darkguibrine ];
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode
