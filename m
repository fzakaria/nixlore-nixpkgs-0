From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postman: 12.20.1 -> 11.99.0
Date: Tue, 18 Aug 2026 19:20:41 +0000
Message-ID: <554026.patch.edb427a0f30a@nixpkgs.nixlore.dev>
In-Reply-To: <554026@nixpkgs.nixlore.dev>
References: <554026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554026/commits/edb427a0f30a6aa6c8e750863c19d840d59f7aa1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postman/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/postman/package.nix b/pkgs/by-name/po/postman/package.nix
index c47f29741297..a3c87914a6e7 100644
--- a/pkgs/by-name/po/postman/package.nix
+++ b/pkgs/by-name/po/postman/package.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "postman";
-  version = "12.20.1";
+  version = "11.99.0";
   src =
     let
       selectSystem =
@@ -25,9 +25,9 @@ let
       name = "postman-${version}.${if stdenvNoCC.hostPlatform.isLinux then "tar.gz" else "zip"}";
       url = "https://dl.pstmn.io/download/version/${version}/${system}";
       hash = selectSystem {
-        aarch64-darwin = "sha256-OmZDcsLxDzFg6k+6LKKGGL2wKXFw2Ak7ftoGcQ60osA=";
-        aarch64-linux = "sha256-0nLRlduJH4uygVIk98GH6PHY+NO0Hi21ES/6lxQxOsI=";
-        x86_64-linux = "sha256-azqnz3sTdxzDrycYAtpmgLxadEmHD2yrY0GufbcjbL8=";
+        aarch64-darwin = "sha256-ZM8Yx2smF/z7veU269KC/pCvjw29dRRm16iK9d19F20=";
+        aarch64-linux = "sha256-GiGXl6v7LK5FqY/DYNjwZQRrEPyQWQnKXee4FRLjv1U=";
+        x86_64-linux = "sha256-gt04no9dEzprO2wGueTC0awk28bz1l9b4U4FEc58WqA=";
       };
     };
 
