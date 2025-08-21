From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] b612: add sternenseemann as maintainer
Date: Thu, 21 Aug 2025 23:42:12 +0000
Message-ID: <435714.patch.0625a6db2c4c@nixpkgs.nixlore.dev>
In-Reply-To: <435714@nixpkgs.nixlore.dev>
References: <435714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435714/commits/0625a6db2c4ca8a12ddd4d92d2226f2d1f96578f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/b6/b612/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/b6/b612/package.nix b/pkgs/by-name/b6/b612/package.nix
index 1bd6ac5a1421..43a811cdd23a 100644
--- a/pkgs/by-name/b6/b612/package.nix
+++ b/pkgs/by-name/b6/b612/package.nix
@@ -46,6 +46,7 @@ stdenvNoCC.mkDerivation rec {
       epl10
       bsd3
     ];
+    maintainers = with lib.maintainers; [ sternenseemann ];
     platforms = lib.platforms.all;
   };
 }
