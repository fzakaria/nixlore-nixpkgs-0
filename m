From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ictree: add license
Date: Fri, 11 Sep 2026 02:45:04 +0000
Message-ID: <562096.patch.2387374facf4@nixpkgs.nixlore.dev>
In-Reply-To: <562096@nixpkgs.nixlore.dev>
References: <562096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562096/commits/2387374facf4aa4377e0ac6f0e6d71a2a7e207a2
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/ictree/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ic/ictree/package.nix b/pkgs/by-name/ic/ictree/package.nix
index e90343b300e1..0fa8ff350254 100644
--- a/pkgs/by-name/ic/ictree/package.nix
+++ b/pkgs/by-name/ic/ictree/package.nix
@@ -24,5 +24,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = [ ];
     mainProgram = "ictree";
+    license = lib.licenses.gpl3Plus;
   };
 })
