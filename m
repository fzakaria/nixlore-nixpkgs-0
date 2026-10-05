From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] lutris: drop unused lua input
Date: Mon, 05 Oct 2026 05:57:00 +0000
Message-ID: <570393.patch.d561eedc3eaa@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393/commits/d561eedc3eaa4f0b0be9491e97015ceb7cf5c43b
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lutris/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index 2ec975da987d..badb812fbe5b 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -87,7 +87,6 @@ buildFHSEnv {
       libnghttp2
 
       # Desmume
-      lua
       agg
       soundtouch
       openal
