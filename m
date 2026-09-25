From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] gsl: adopt
Date: Fri, 25 Sep 2026 18:06:28 +0000
Message-ID: <566920.patch.7e0ffc0b4925@nixpkgs.nixlore.dev>
In-Reply-To: <566920@nixpkgs.nixlore.dev>
References: <566920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566920/commits/7e0ffc0b4925f88d81db2a66601f636bea0186e7
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 213ada6d7bb1403b6b1103d8d36fbee484d4c4d5)
---
 pkgs/by-name/gs/gsl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gs/gsl/package.nix b/pkgs/by-name/gs/gsl/package.nix
index 947d90bf686d..222eb3678d15 100644
--- a/pkgs/by-name/gs/gsl/package.nix
+++ b/pkgs/by-name/gs/gsl/package.nix
@@ -67,5 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
       extensive test suite.
     '';
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ coolcuber ];
   };
 })
