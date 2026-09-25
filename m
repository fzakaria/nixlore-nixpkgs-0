From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-dymo: restrict to linux platform
Date: Fri, 25 Sep 2026 20:36:42 +0000
Message-ID: <566951.patch.650e0a22b139@nixpkgs.nixlore.dev>
In-Reply-To: <566951@nixpkgs.nixlore.dev>
References: <566951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566951/commits/650e0a22b139385632a4376fc698f6aaac0a20a8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-dymo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cu/cups-dymo/package.nix b/pkgs/by-name/cu/cups-dymo/package.nix
index dc6162fd8a75..775d6f5763c6 100644
--- a/pkgs/by-name/cu/cups-dymo/package.nix
+++ b/pkgs/by-name/cu/cups-dymo/package.nix
@@ -32,5 +32,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.dymo.com/";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ makefu ];
+    platforms = lib.platforms.linux;
   };
 }
