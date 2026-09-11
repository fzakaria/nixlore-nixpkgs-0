From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gutenprint-bin: add license
Date: Fri, 11 Sep 2026 02:37:11 +0000
Message-ID: <562092.patch.cd5d354a96d0@nixpkgs.nixlore.dev>
In-Reply-To: <562092@nixpkgs.nixlore.dev>
References: <562092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562092/commits/cd5d354a96d0727802d97606baf5aecc824a70cc
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gutenprint-bin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gu/gutenprint-bin/package.nix b/pkgs/by-name/gu/gutenprint-bin/package.nix
index bfd52df28b88..86c7e31d3f06 100644
--- a/pkgs/by-name/gu/gutenprint-bin/package.nix
+++ b/pkgs/by-name/gu/gutenprint-bin/package.nix
@@ -83,5 +83,6 @@ stdenv.mkDerivation {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     description = "Some additional CUPS drivers including Canon drivers";
     platforms = [ "x86_64-linux" ];
+    license = lib.licenses.gpl2Plus;
   };
 }
