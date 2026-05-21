From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] topcom: added meta.platforms
Date: Thu, 21 May 2026 17:16:39 +0000
Message-ID: <522728.patch.0d2135b47961@nixpkgs.nixlore.dev>
In-Reply-To: <522728@nixpkgs.nixlore.dev>
References: <522728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522728/commits/0d2135b47961b09bb58802a228567cfbf47d6a4c
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topcom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/to/topcom/package.nix b/pkgs/by-name/to/topcom/package.nix
index 38772035df8e..8d7b1030b099 100644
--- a/pkgs/by-name/to/topcom/package.nix
+++ b/pkgs/by-name/to/topcom/package.nix
@@ -79,5 +79,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.wm.uni-bayreuth.de/de/team/rambau_joerg/TOPCOM/index.html";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ coolcuber ];
+    platforms = lib.platforms.unix;
   };
 })
