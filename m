From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulseview: change from pcre to pcre2
Date: Sat, 30 May 2026 08:29:14 +0000
Message-ID: <525877.patch.3e200d7d5431@nixpkgs.nixlore.dev>
In-Reply-To: <525877@nixpkgs.nixlore.dev>
References: <525877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525877/commits/3e200d7d5431cc27a3252be4dd93be1ff1800ef4
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pcre is EOL.

Ref. https://github.com/NixOS/nixpkgs/issues/356387.
---
 pkgs/by-name/pu/pulseview/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/pulseview/package.nix b/pkgs/by-name/pu/pulseview/package.nix
index eae130b779ee..e0da9a989085 100644
--- a/pkgs/by-name/pu/pulseview/package.nix
+++ b/pkgs/by-name/pu/pulseview/package.nix
@@ -13,7 +13,7 @@
   libftdi1,
   hidapi,
   glibmm,
-  pcre,
+  pcre2,
   python3,
   bluez,
   libsForQt5,
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
     libftdi1
     hidapi
     glibmm
-    pcre
+    pcre2
     python3
     libsForQt5.qtsvg
   ]
