From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python2Packages.wcwidth: typo
Date: Mon, 30 Mar 2026 15:10:30 +0000
Message-ID: <505027.patch.eb04b1bcbdbf@nixpkgs.nixlore.dev>
In-Reply-To: <505027@nixpkgs.nixlore.dev>
References: <505027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505027/commits/eb04b1bcbdbf7907f42d3880ac79588a77811d6c
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python2-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 9f09c1c044b5..8784cb32b65a 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -61,7 +61,7 @@ with super;
 
   six = disabled super.six;
 
-  wcwidth = disabled super.wcwitch;
+  wcwidth = disabled super.wcwidth;
 
   wheel = callPackage ../development/python2-modules/wheel { };
 
