From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-desktop: remove yuka from maintainers
Date: Sun, 25 Oct 2026 18:18:22 +0000
Message-ID: <578932.patch.e4e5e29081c2@nixpkgs.nixlore.dev>
In-Reply-To: <578932@nixpkgs.nixlore.dev>
References: <578932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578932/commits/e4e5e29081c2b5a7e1eda8d8bccca5a8d6f72a35
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-desktop/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index 7b4107420c78..020878e5b075 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -193,7 +193,6 @@ buildNpmPackage (finalAttrs: {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       pinpox
-      yuka
       Br1ght0ne
       wrench-exile-legacy
     ];
