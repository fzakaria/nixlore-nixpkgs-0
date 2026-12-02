From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stashcat: 6.58.0 -> 6.59.0
Date: Wed, 02 Dec 2026 11:33:29 +0000
Message-ID: <596564.patch.e16a108ac0ed@nixpkgs.nixlore.dev>
In-Reply-To: <596564@nixpkgs.nixlore.dev>
References: <596564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596564/commits/e16a108ac0ed2c66f2e6c2eaffa9c600d78c8ef3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stashcat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stashcat/package.nix b/pkgs/by-name/st/stashcat/package.nix
index ec78df9cbf8c..6f8b3f0471a8 100644
--- a/pkgs/by-name/st/stashcat/package.nix
+++ b/pkgs/by-name/st/stashcat/package.nix
@@ -24,11 +24,11 @@
 stdenv.mkDerivation (finalAttrs: {
 
   pname = "stashcat";
-  version = "6.58.0";
+  version = "6.59.0";
 
   src = fetchurl {
     url = "http://deb.stashcat.com/repo01/dists/stashcat-dc/main/binary-amd64/stashcat-dc/${finalAttrs.pname}_${finalAttrs.version}_amd64.deb";
-    hash = "sha512-4F9MqP8dOG+S6nJEORVFL4vY8Hv/AnjhDlP7EiC5xuhox48Mv6uhXqR9aZSzmNxkOG7V/JSrNa6gwg0lv0L4NA==";
+    hash = "sha512-ezOPPwJTDLLz81ddZg6Tft4ta3Jh1LQPZEAHz94oIDoc9fM9Tn5Qj3IAncvDKDXE5bEzKohWfhC1dEOZYGT8UQ==";
   };
 
   strictDeps = true;
