From: "Karun Sandhu" <karun@sndh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lunatask: add myself as a maintainer
Date: Sat, 07 Feb 2026 12:56:25 +0000
Message-ID: <487952.patch.c0a5a10aef4e@nixpkgs.nixlore.dev>
In-Reply-To: <487952@nixpkgs.nixlore.dev>
References: <487952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487952/commits/c0a5a10aef4e6f9b2cefaeb050856f19debab470
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunatask/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lunatask/package.nix b/pkgs/by-name/lu/lunatask/package.nix
index 1f19c761b38b..205ad0a86a28 100644
--- a/pkgs/by-name/lu/lunatask/package.nix
+++ b/pkgs/by-name/lu/lunatask/package.nix
@@ -41,7 +41,10 @@ appimageTools.wrapType2 {
     changelog = "https://lunatask.app/releases/${version}";
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ zi3m5f ];
+    maintainers = with lib.maintainers; [
+      MrSom3body
+      zi3m5f
+    ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "lunatask";
   };
