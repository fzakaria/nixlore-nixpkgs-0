From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urn-timer: limit to linux platform
Date: Wed, 16 Sep 2026 18:56:59 +0000
Message-ID: <563992.patch.bbb6d50d1062@nixpkgs.nixlore.dev>
In-Reply-To: <563992@nixpkgs.nixlore.dev>
References: <563992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563992/commits/bbb6d50d1062ee91aa66db4143354102543c5ac6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urn-timer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ur/urn-timer/package.nix b/pkgs/by-name/ur/urn-timer/package.nix
index ceacb81c3acf..2c7bd7990f4c 100644
--- a/pkgs/by-name/ur/urn-timer/package.nix
+++ b/pkgs/by-name/ur/urn-timer/package.nix
@@ -49,5 +49,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ fgaz ];
     mainProgram = "urn-gtk";
+    platforms = lib.platforms.linux;
   };
 }
