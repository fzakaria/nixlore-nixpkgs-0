From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dejavu-fonts: add license to wrapper
Date: Fri, 11 Sep 2026 03:41:41 +0000
Message-ID: <562118.patch.079f365fa535@nixpkgs.nixlore.dev>
In-Reply-To: <562118@nixpkgs.nixlore.dev>
References: <562118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562118/commits/079f365fa5353e0026d4647b1003ebe83b08affe
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dejavu_fontsEnv/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/dejavu_fontsEnv/package.nix b/pkgs/by-name/de/dejavu_fontsEnv/package.nix
index 2e215d31f691..6421a800f1f7 100644
--- a/pkgs/by-name/de/dejavu_fontsEnv/package.nix
+++ b/pkgs/by-name/de/dejavu_fontsEnv/package.nix
@@ -6,4 +6,5 @@
 buildEnv {
   inherit (dejavu_fonts) pname version;
   paths = [ dejavu_fonts.out ];
+  meta.license = dejavu_fonts.meta.license;
 }
