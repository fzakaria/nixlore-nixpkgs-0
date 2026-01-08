From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sm64coopdx: use `sm64coopdx` as desktopName
Date: Thu, 08 Jan 2026 21:18:39 +0000
Message-ID: <478203.patch.7a283a4a7c7e@nixpkgs.nixlore.dev>
In-Reply-To: <478203@nixpkgs.nixlore.dev>
References: <478203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478203/commits/7a283a4a7c7ebdbe34b72a30974d396cef03303b
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/sm64coopdx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/sm64coopdx/package.nix b/pkgs/by-name/sm/sm64coopdx/package.nix
index bfbbd17c1d8c..5e8d606d0479 100644
--- a/pkgs/by-name/sm/sm64coopdx/package.nix
+++ b/pkgs/by-name/sm/sm64coopdx/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
   desktopItems = [
     (makeDesktopItem {
       name = finalAttrs.pname;
-      desktopName = "Super Mario 64 Coop Deluxe";
+      desktopName = "sm64coopdx";
       exec = "sm64coopdx";
       icon = finalAttrs.pname;
       categories = [ "Game" ];
