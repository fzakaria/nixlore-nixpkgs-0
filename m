From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ppsspp: add myself to maintainers
Date: Thu, 10 Dec 2026 00:00:34 +0000
Message-ID: <600103.patch.dfe3df647997@nixpkgs.nixlore.dev>
In-Reply-To: <600103@nixpkgs.nixlore.dev>
References: <600103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600103/commits/dfe3df64799755f8c474ea36a030a663fc8d689c
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/ppsspp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pp/ppsspp/package.nix b/pkgs/by-name/pp/ppsspp/package.nix
index 44d03a388418..da6a407edcd2 100644
--- a/pkgs/by-name/pp/ppsspp/package.nix
+++ b/pkgs/by-name/pp/ppsspp/package.nix
@@ -127,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
       not run those.
     '';
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Gliczy ];
     mainProgram = "ppsspp";
     platforms = lib.platforms.linux;
   };
