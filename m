From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Dele=C5=84kec?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsb_release: unbreak
Date: Thu, 19 Feb 2026 09:50:12 +0000
Message-ID: <492031.patch.8638aa8b7377@nixpkgs.nixlore.dev>
In-Reply-To: <492031@nixpkgs.nixlore.dev>
References: <492031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492031/commits/8638aa8b73776a3d6ae61d187ae7a920421c224c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsb-release/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ls/lsb-release/package.nix b/pkgs/by-name/ls/lsb-release/package.nix
index 46c6d2839022..4e5f82c2c8ab 100644
--- a/pkgs/by-name/ls/lsb-release/package.nix
+++ b/pkgs/by-name/ls/lsb-release/package.nix
@@ -7,6 +7,7 @@
 }:
 
 replaceVarsWith {
+  name = "lsb_release"; # Needed for lsb_release script name
   pname = "lsb_release";
   version = lib.trivial.release;
 
