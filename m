From: "Alexandru Nechita" <alexandru.italia32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] webeep-sync: add alexandru0-dev as maintainer
Date: Wed, 25 Nov 2026 12:03:40 +0000
Message-ID: <593020.patch.e490d99447d7@nixpkgs.nixlore.dev>
In-Reply-To: <593020@nixpkgs.nixlore.dev>
References: <593020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593020/commits/e490d99447d7c7cc15ad1c91450cd709fe15e93f
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webeep-sync/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/webeep-sync/package.nix b/pkgs/by-name/we/webeep-sync/package.nix
index 46cebcf775d5..18205550760d 100644
--- a/pkgs/by-name/we/webeep-sync/package.nix
+++ b/pkgs/by-name/we/webeep-sync/package.nix
@@ -119,7 +119,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/toto04/webeep-sync";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.lnk3 ];
+    maintainers = with lib.maintainers; [
+      alexandru0-dev
+      lnk3
+    ];
     mainProgram = "webeep-sync";
   };
 })
