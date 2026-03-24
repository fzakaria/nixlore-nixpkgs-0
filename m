From: "Sav Tripodi" <sav@sanico.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gh: add maintainer savtrip
Date: Tue, 24 Mar 2026 11:18:05 +0000
Message-ID: <503005.patch.7901d8a6cf82@nixpkgs.nixlore.dev>
In-Reply-To: <503005@nixpkgs.nixlore.dev>
References: <503005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503005/commits/7901d8a6cf82aaa56fb3cda297376a65b578a634
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index e66bc2b85a03..af8512eaaf00 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -63,6 +63,7 @@ buildGo126Module (finalAttrs: {
     maintainers = with lib.maintainers; [
       mdaniels5757
       zowoq
+      savtrip
     ];
   };
 })
