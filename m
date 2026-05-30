From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulseview: remove unused pcre
Date: Sat, 30 May 2026 08:56:25 +0000
Message-ID: <525883.patch.2b706611eb0a@nixpkgs.nixlore.dev>
In-Reply-To: <525883@nixpkgs.nixlore.dev>
References: <525883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525883/commits/2b706611eb0a685987397837a88122706c865c3e
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pcre is EOL and there are no references to "pcre" in the source code.

Ref. https://github.com/NixOS/nixpkgs/issues/356387.
---
 pkgs/by-name/pu/pulseview/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pu/pulseview/package.nix b/pkgs/by-name/pu/pulseview/package.nix
index eae130b779ee..86c2f3705a08 100644
--- a/pkgs/by-name/pu/pulseview/package.nix
+++ b/pkgs/by-name/pu/pulseview/package.nix
@@ -13,7 +13,6 @@
   libftdi1,
   hidapi,
   glibmm,
-  pcre,
   python3,
   bluez,
   libsForQt5,
@@ -49,7 +48,6 @@ stdenv.mkDerivation {
     libftdi1
     hidapi
     glibmm
-    pcre
     python3
     libsForQt5.qtsvg
   ]
