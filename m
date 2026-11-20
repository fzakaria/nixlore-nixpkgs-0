From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtexprintf: 1.31 -> .1.31
Date: Fri, 20 Nov 2026 13:01:56 +0000
Message-ID: <590849.patch.224edd318809@nixpkgs.nixlore.dev>
In-Reply-To: <590849@nixpkgs.nixlore.dev>
References: <590849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590849/commits/224edd31880949488a9d42b80040a22b3ad54da2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtexprintf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libtexprintf/package.nix b/pkgs/by-name/li/libtexprintf/package.nix
index b77c26960544..872b764f3c8d 100644
--- a/pkgs/by-name/li/libtexprintf/package.nix
+++ b/pkgs/by-name/li/libtexprintf/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtexprintf";
-  version = "1.31";
+  version = ".1.31";
   __structuredAttrs = true;
   strictDeps = true;
 
