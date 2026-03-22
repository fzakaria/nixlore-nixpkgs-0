From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua5: lua5_2_compat -> lua5_5_compat
Date: Sun, 22 Mar 2026 21:49:49 +0000
Message-ID: <502316.patch.5d80fd696ff5@nixpkgs.nixlore.dev>
In-Reply-To: <502316@nixpkgs.nixlore.dev>
References: <502316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502316/commits/5d80fd696ff559164f36413b322195f05f357d68
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb60833f9f21..8e96250bce05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5056,7 +5056,7 @@ with pkgs;
     luajit_openresty
     ;
 
-  lua5 = lua5_2_compat;
+  lua5 = lua5_5_compat;
   lua = lua5;
 
   lua51Packages = recurseIntoAttrs lua5_1.pkgs;
