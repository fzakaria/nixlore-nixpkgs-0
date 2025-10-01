From: "Peritia" <peritia@peritia.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nbtexplorer: add Peritia-System as Maintainer
Date: Wed, 01 Oct 2025 06:40:31 +0000
Message-ID: <447651.patch.8ad2d1a91e81@nixpkgs.nixlore.dev>
In-Reply-To: <447651@nixpkgs.nixlore.dev>
References: <447651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447651/commits/8ad2d1a91e813cab9dfe547c0a7f44aa28ce4b2f
X-GitHub-Login: Peritia-System
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbtexplorer/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/nb/nbtexplorer/default.nix b/pkgs/by-name/nb/nbtexplorer/default.nix
index 54068e25f1c6..b847897941ee 100644
--- a/pkgs/by-name/nb/nbtexplorer/default.nix
+++ b/pkgs/by-name/nb/nbtexplorer/default.nix
@@ -41,8 +41,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/jaquadro/NBTExplorer";
     license = licenses.mit;
     platforms = platforms.unix;
-    # I won't call myself a maintainer since this didn't receive updates
-    # in 8 Years but if it ever updates count me in as the maintainer
-    maintainers = with maintainers; [];
+    maintainers = with maintainers; [Peritia-System];
   };
 }
