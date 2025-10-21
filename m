From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] genmap: mark as broken on darwin
Date: Tue, 21 Oct 2025 12:33:50 +0000
Message-ID: <454191.patch.593d2ac61dc2@nixpkgs.nixlore.dev>
In-Reply-To: <454191@nixpkgs.nixlore.dev>
References: <454191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454191/commits/593d2ac61dc262047cf636a5893e468c67f6ddf1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/genmap/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ge/genmap/package.nix b/pkgs/by-name/ge/genmap/package.nix
index 1c26feb1209a..f3ab17dcbe89 100644
--- a/pkgs/by-name/ge/genmap/package.nix
+++ b/pkgs/by-name/ge/genmap/package.nix
@@ -46,5 +46,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/cpockrandt/genmap";
     maintainers = with lib.maintainers; [ jbedo ];
     platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
