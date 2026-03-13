From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ysfx: add bitbloxhub as maintainer
Date: Fri, 13 Mar 2026 21:51:52 +0000
Message-ID: <499688.patch.0d3a96779519@nixpkgs.nixlore.dev>
In-Reply-To: <499688@nixpkgs.nixlore.dev>
References: <499688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499688/commits/0d3a96779519c0d29ea1c0024df270e08d8da260
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ys/ysfx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ys/ysfx/package.nix b/pkgs/by-name/ys/ysfx/package.nix
index 58bda25915e0..edeacea28146 100644
--- a/pkgs/by-name/ys/ysfx/package.nix
+++ b/pkgs/by-name/ys/ysfx/package.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
     description = "Hosting library for JSFX";
     homepage = "https://github.com/JoepVanlier/ysfx";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.bitbloxhub ];
     platforms = lib.platforms.linux;
   };
 }
