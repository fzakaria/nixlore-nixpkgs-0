From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: add whispersofthedawn as maintainer
Date: Sat, 12 Sep 2026 15:03:14 +0000
Message-ID: <562618.patch.dc1719e96d76@nixpkgs.nixlore.dev>
In-Reply-To: <562618@nixpkgs.nixlore.dev>
References: <562618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562618/commits/dc1719e96d76526c69733dc1d59d1bdde5a090f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3fc3277e8b51089534b598838f71ed13248520c3)
---
 pkgs/by-name/to/tor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
index f7f8824a4b0c..9a508536a4ba 100644
--- a/pkgs/by-name/to/tor/package.nix
+++ b/pkgs/by-name/to/tor/package.nix
@@ -151,6 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       thoughtpolice
       prusnak
+      whispersofthedawn
     ];
     platforms = lib.platforms.unix;
   };
