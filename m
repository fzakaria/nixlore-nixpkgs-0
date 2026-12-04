From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dos2unix: set meta.mainProgram
Date: Fri, 04 Dec 2026 16:40:01 +0000
Message-ID: <597561.patch.6b8892270f42@nixpkgs.nixlore.dev>
In-Reply-To: <597561@nixpkgs.nixlore.dev>
References: <597561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597561/commits/6b8892270f42f564ec4cdf4d80679d06739e28d4
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dos2unix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/do/dos2unix/package.nix b/pkgs/by-name/do/dos2unix/package.nix
index fa38f8084182..7fba2f055827 100644
--- a/pkgs/by-name/do/dos2unix/package.nix
+++ b/pkgs/by-name/do/dos2unix/package.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://waterlander.net/dos2unix/";
     changelog = "https://sourceforge.net/p/dos2unix/dos2unix/ci/dos2unix-${finalAttrs.version}/tree/dos2unix/NEWS.txt?format=raw";
     license = lib.licenses.bsd2;
+    mainProgram = "dos2unix";
     maintainers = with lib.maintainers; [ highghlow ];
     platforms = lib.platforms.all;
   };
