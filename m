From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wpsoffice-cn: remove unused deps
Date: Mon, 23 Mar 2026 01:53:17 +0000
Message-ID: <502377.patch.fb9550b0be4b@nixpkgs.nixlore.dev>
In-Reply-To: <502377@nixpkgs.nixlore.dev>
References: <502377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502377/commits/fb9550b0be4b51bd2265254d629e3f7aa95e7ab9
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpsoffice-cn/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wp/wpsoffice-cn/package.nix b/pkgs/by-name/wp/wpsoffice-cn/package.nix
index f2508c920bc6..824e7fa7ee74 100644
--- a/pkgs/by-name/wp/wpsoffice-cn/package.nix
+++ b/pkgs/by-name/wp/wpsoffice-cn/package.nix
@@ -13,7 +13,6 @@
   libjpeg,
   libtool,
   libxkbcommon,
-  nss,
   nspr,
   udev,
   gtk3,
