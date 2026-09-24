From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] gsl: adopt
Date: Thu, 24 Sep 2026 21:16:27 +0000
Message-ID: <566647.patch.213ada6d7bb1@nixpkgs.nixlore.dev>
In-Reply-To: <566647@nixpkgs.nixlore.dev>
References: <566647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566647/commits/213ada6d7bb1403b6b1103d8d36fbee484d4c4d5
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
