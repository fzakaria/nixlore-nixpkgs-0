From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] usque: add xyenon as maintainer
Date: Fri, 21 Aug 2026 06:37:12 +0000
Message-ID: <554941.patch.2cce29fbb153@nixpkgs.nixlore.dev>
In-Reply-To: <554941@nixpkgs.nixlore.dev>
References: <554941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554941/commits/2cce29fbb1535aa9b01763130fbf6efd78248682
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usque/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/us/usque/package.nix b/pkgs/by-name/us/usque/package.nix
index f9b3d43a3aa6..0a954085ecc2 100644
--- a/pkgs/by-name/us/usque/package.nix
+++ b/pkgs/by-name/us/usque/package.nix
@@ -52,7 +52,10 @@ buildGoModule (finalAttrs: {
 
   meta = {
     mainProgram = "usque";
-    maintainers = with lib.maintainers; [ xddxdd ];
+    maintainers = with lib.maintainers; [
+      xddxdd
+      xyenon
+    ];
     description = "Open-source reimplementation of the Cloudflare WARP client's MASQUE protocol";
     homepage = "https://github.com/Diniboy1123/usque";
     license = lib.licenses.mit;
