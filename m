From: "Mike cm" <mikecmcleod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] textadept: formatting
Date: Wed, 12 Aug 2026 17:13:31 +0000
Message-ID: <551954.patch.f1377d313288@nixpkgs.nixlore.dev>
In-Reply-To: <551954@nixpkgs.nixlore.dev>
References: <551954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551954/commits/f1377d31328896cd0e264e4420c410d3bb5d5ac1
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/by-name/te/textadept/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/te/textadept/package.nix b/pkgs/by-name/te/textadept/package.nix
index dd6fded9dac7..7ce9e7e1cf29 100644
--- a/pkgs/by-name/te/textadept/package.nix
+++ b/pkgs/by-name/te/textadept/package.nix
@@ -6,7 +6,6 @@
   cmake,
   withQt ? true,
   qt6, 
-  qt6Packages,
   withCurses ? false,
   ncurses,
 }:
