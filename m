From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvpn-learnaddress: mark as unfree due to no license
Date: Fri, 11 Sep 2026 01:47:56 +0000
Message-ID: <562072.patch.44922aee59ba@nixpkgs.nixlore.dev>
In-Reply-To: <562072@nixpkgs.nixlore.dev>
References: <562072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562072/commits/44922aee59ba59c82f3dc14595c7e0d9f736b3fd
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openvpn/openvpn_learnaddress.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/openvpn/openvpn_learnaddress.nix b/pkgs/tools/networking/openvpn/openvpn_learnaddress.nix
index d09309bbadcb..e960590643be 100644
--- a/pkgs/tools/networking/openvpn/openvpn_learnaddress.nix
+++ b/pkgs/tools/networking/openvpn/openvpn_learnaddress.nix
@@ -43,5 +43,6 @@ stdenv.mkDerivation {
     homepage = "https://gist.github.com/offlinehacker/4058733/";
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    license = lib.licenses.unfree;
   };
 }
