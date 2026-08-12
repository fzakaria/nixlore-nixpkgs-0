From: "Mike cm" <mikecmcleod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Tetxadept: update format
Date: Wed, 12 Aug 2026 17:13:29 +0000
Message-ID: <551954.patch.cf38aca9179d@nixpkgs.nixlore.dev>
In-Reply-To: <551954@nixpkgs.nixlore.dev>
References: <551954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551954/commits/cf38aca9179dcb084bbb487795d70241b937528e
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/textadept/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/textadept/package.nix b/pkgs/by-name/te/textadept/package.nix
index 12a3ddf76b66..ecadd35baef9 100644
--- a/pkgs/by-name/te/textadept/package.nix
+++ b/pkgs/by-name/te/textadept/package.nix
@@ -5,7 +5,8 @@
   fetchurl,
   cmake,
   withQt ? true,
-  qt6, qt6Packages,
+  qt6, 
+  qt6Packages,
   withCurses ? false,
   ncurses,
 }:
