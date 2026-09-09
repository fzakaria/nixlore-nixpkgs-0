From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freebsd.gencat: nixfmt
Date: Wed, 09 Sep 2026 23:19:41 +0000
Message-ID: <561756.patch.50483eb35a40@nixpkgs.nixlore.dev>
In-Reply-To: <561756@nixpkgs.nixlore.dev>
References: <561756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561756/commits/50483eb35a40b4f7b197bd2c6343fabf2395025e
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/gencat.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/gencat.nix b/pkgs/os-specific/bsd/freebsd/pkgs/gencat.nix
index fd28d9f2c2c7..cb44a3cdff40 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/gencat.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/gencat.nix
@@ -1,5 +1,6 @@
 {
-  lib, mkDerivation,
+  lib,
+  mkDerivation,
 }:
 
 mkDerivation {
