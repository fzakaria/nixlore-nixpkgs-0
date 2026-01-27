From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gparted: 1.7.0 -> 1.8.1
Date: Tue, 27 Jan 2026 00:39:24 +0000
Message-ID: <484240.patch.b107793a45b2@nixpkgs.nixlore.dev>
In-Reply-To: <484240@nixpkgs.nixlore.dev>
References: <484240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484240/commits/b107793a45b26f9f410f2f7a90cdf62518ade27e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gparted/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gparted/package.nix b/pkgs/by-name/gp/gparted/package.nix
index 2f62aff4e2dc..bd4412b7a1a5 100644
--- a/pkgs/by-name/gp/gparted/package.nix
+++ b/pkgs/by-name/gp/gparted/package.nix
@@ -42,11 +42,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gparted";
-  version = "1.7.0";
+  version = "1.8.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/gparted/gparted-${finalAttrs.version}.tar.gz";
-    hash = "sha256-hK47mXPkQ6IXXweqDcKs7q2xUB4PiVPOyDsOwzR7fVI=";
+    hash = "sha256-ZziKxAX5/pKkBjbLA7Dh4LtkA62JzMF0sv8ZDvbzI0k=";
   };
 
   # Tries to run `pkexec --version` to get version.
