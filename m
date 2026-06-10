From: "Sir0ne" <vivian@hausofwong.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] fcitx5-ilo-sitelen: enable _structuredAttrs
Date: Wed, 10 Jun 2026 09:34:21 +0000
Message-ID: <530279.patch.c36940e27d94@nixpkgs.nixlore.dev>
In-Reply-To: <530279@nixpkgs.nixlore.dev>
References: <530279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530279/commits/c36940e27d946d2b5b8e0de905396af32b198b76
X-GitHub-Login: Sir0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix b/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix
index 1482101bca2b..8af87b8933f2 100644
--- a/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix
+++ b/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
   ];
   
   strictDeps = true;
-  _structuredArrts = true;
+  _structuredAttrs = true;
   
 
   meta = {
