From: "Luchang Jin" <ljin.luchang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] typora: Update alternative src url
Date: Sat, 04 Oct 2025 21:54:34 +0000
Message-ID: <448649.patch.0f9e7cc91eba@nixpkgs.nixlore.dev>
In-Reply-To: <448649@nixpkgs.nixlore.dev>
References: <448649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448649/commits/0f9e7cc91eba6141c381fbf3574a460a780111c5
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c1a16c342713d70855e110b81217d679e73c7be0)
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
