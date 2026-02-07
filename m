From: "ilkecan" <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyguard: add ilkecan to maintainers
Date: Sat, 07 Feb 2026 11:32:42 +0000
Message-ID: <487925.patch.d8f7f9ea5322@nixpkgs.nixlore.dev>
In-Reply-To: <487925@nixpkgs.nixlore.dev>
References: <487925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487925/commits/d8f7f9ea532257e0868e00b662053655966a1b16
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyguard/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index affd683a2b1a..0c89df004448 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/AChep/keyguard-app";
     mainProgram = "Keyguard";
     license = lib.licenses.unfree;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ ilkecan ];
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode
