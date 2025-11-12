From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gxmatcheq-lv2: mark as linux-only
Date: Wed, 12 Nov 2025 13:10:17 +0000
Message-ID: <460919.patch.a797f0712c73@nixpkgs.nixlore.dev>
In-Reply-To: <460919@nixpkgs.nixlore.dev>
References: <460919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460919/commits/a797f0712c7381c1db21dcc7970ed35cd9c31526
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gx/gxmatcheq-lv2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gx/gxmatcheq-lv2/package.nix b/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
index 340f1b9a895c..b05b5516b651 100644
--- a/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
+++ b/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
@@ -43,5 +43,6 @@ buildStdenv.mkDerivation (finalAttrs: {
     description = "Matching Equalizer to apply EQ curve from one source to another source";
     maintainers = with lib.maintainers; [ magnetophon ];
     license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
   };
 })
