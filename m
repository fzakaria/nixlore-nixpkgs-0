From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] etcd_3_5: remove offline from maintainers for inactivity
Date: Fri, 01 Aug 2025 17:31:54 +0000
Message-ID: <430176.patch.6c2897852656@nixpkgs.nixlore.dev>
In-Reply-To: <430176@nixpkgs.nixlore.dev>
References: <430176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430176/commits/6c2897852656e66543df52aca8913661f5896a0e
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/etcd/3_5/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/etcd/3_5/default.nix b/pkgs/servers/etcd/3_5/default.nix
index f67f7fee8ee9..6d0234c6cbd1 100644
--- a/pkgs/servers/etcd/3_5/default.nix
+++ b/pkgs/servers/etcd/3_5/default.nix
@@ -31,7 +31,6 @@ let
     homepage = "https://etcd.io/";
     maintainers = with maintainers; [
       dtomvan
-      offline
     ];
     platforms = platforms.darwin ++ platforms.linux;
   };
