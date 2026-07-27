From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmp: fix licensing
Date: Mon, 27 Jul 2026 12:41:16 +0000
Message-ID: <546292.patch.31c2a17e67aa@nixpkgs.nixlore.dev>
In-Reply-To: <546292@nixpkgs.nixlore.dev>
References: <546292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546292/commits/31c2a17e67aa15aede382b8f83d85b5ada3bd9b1
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gmp/6.x.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/gmp/6.x.nix b/pkgs/development/libraries/gmp/6.x.nix
index e9ed9207b05d..a8e316578829 100644
--- a/pkgs/development/libraries/gmp/6.x.nix
+++ b/pkgs/development/libraries/gmp/6.x.nix
@@ -81,10 +81,12 @@ let
     meta = {
       homepage = "https://gmplib.org/";
       description = "GNU multiple precision arithmetic library";
-      license = with lib.licenses; [
-        lgpl3Only
-        gpl2Only
-      ];
+      license =
+        with lib.licenses;
+        OR [
+          lgpl3Plus
+          gpl2Plus
+        ];
 
       longDescription = ''
         GMP is a free library for arbitrary precision arithmetic, operating
