From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xdotool: enable on darwin
Date: Sun, 19 Apr 2026 00:00:17 +0000
Message-ID: <511271.patch.8754cb78a75b@nixpkgs.nixlore.dev>
In-Reply-To: <511271@nixpkgs.nixlore.dev>
References: <511271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511271/commits/8754cb78a75b3c43bc900e71a13f562447999404
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdotool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xd/xdotool/package.nix b/pkgs/by-name/xd/xdotool/package.nix
index 594480146484..9ad891e94f99 100644
--- a/pkgs/by-name/xd/xdotool/package.nix
+++ b/pkgs/by-name/xd/xdotool/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       nick-linux
     ];
-    platforms = with lib.platforms; linux;
+    platforms = with lib.platforms; unix;
     mainProgram = "xdotool";
   };
 })
