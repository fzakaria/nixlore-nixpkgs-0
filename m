From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mochi: add piotrkwiecinski as maintainer
Date: Sun, 15 Mar 2026 19:14:51 +0000
Message-ID: <500183.patch.6c4d5ec4b217@nixpkgs.nixlore.dev>
In-Reply-To: <500183@nixpkgs.nixlore.dev>
References: <500183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500183/commits/6c4d5ec4b21750556b0adb2afbd4ef096e1c165e
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mochi/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mochi/package.nix b/pkgs/by-name/mo/mochi/package.nix
index f8f85c6b3b67..76d0505321d1 100644
--- a/pkgs/by-name/mo/mochi/package.nix
+++ b/pkgs/by-name/mo/mochi/package.nix
@@ -74,7 +74,10 @@ let
     license = lib.licenses.unfree;
     mainProgram = "mochi";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ poopsicles ];
+    maintainers = with lib.maintainers; [
+      piotrkwiecinski
+      poopsicles
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 in
