From: "Luchang Jin" <ljin.luchang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typora: Update alternative src url
Date: Sun, 10 Aug 2025 05:46:08 +0000
Message-ID: <432443.patch.c1a16c342713@nixpkgs.nixlore.dev>
In-Reply-To: <432443@nixpkgs.nixlore.dev>
References: <432443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432443/commits/c1a16c342713d70855e110b81217d679e73c7be0
X-GitHub-Login: jinluchang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typora/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
index fd8e2a6944dd..b09e6039f341 100644
--- a/pkgs/by-name/ty/typora/package.nix
+++ b/pkgs/by-name/ty/typora/package.nix
@@ -26,7 +26,7 @@ let
   src = fetchurl {
     urls = [
       "https://download.typora.io/linux/typora_${version}_amd64.deb"
-      "https://download2.typoraio.cn/linux/typora_${version}_amd64.deb"
+      "https://downloads.typoraio.cn/linux/typora_${version}_amd64.deb"
     ];
     hash = "sha256-7auxTtdVafvM2fIpQVvEey1Q6eLVG3mLdjdZXcqSE/Q=";
   };
