From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kcgi: adopted by chillcicada
Date: Wed, 04 Mar 2026 09:04:20 +0000
Message-ID: <496521.patch.df2bf49464c1@nixpkgs.nixlore.dev>
In-Reply-To: <496521@nixpkgs.nixlore.dev>
References: <496521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496521/commits/df2bf49464c1a5930d1a44339c94261ff611a72e
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcgi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/kc/kcgi/package.nix b/pkgs/by-name/kc/kcgi/package.nix
index d97fa7794d94..d93db82ba097 100644
--- a/pkgs/by-name/kc/kcgi/package.nix
+++ b/pkgs/by-name/kc/kcgi/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Minimal CGI and FastCGI library for C/C++";
     license = lib.licenses.isc;
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ chillcicada ];
     mainProgram = "kfcgi";
   };
 })
