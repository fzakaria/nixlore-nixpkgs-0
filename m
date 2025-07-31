From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] packages-config: Add windows package set for search.nixos.org
Date: Thu, 31 Jul 2025 19:51:15 +0000
Message-ID: <429938.patch.fca74be0ff41@nixpkgs.nixlore.dev>
In-Reply-To: <429938@nixpkgs.nixlore.dev>
References: <429938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429938/commits/fca74be0ff4164c2a0341e9d818815032ebe5c61
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/packages-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index a30f233c32cd..7cf415ac8050 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -24,6 +24,7 @@
         roundcubePlugins
         sourceHanPackages
         zabbix60
+        windows
         ;
 
       # Make sure haskell.compiler is included, so alternative GHC versions show up,
