From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldapvi: fix invalid unstable version scheme
Date: Tue, 22 Sep 2026 13:48:15 +0000
Message-ID: <565851.patch.057db171a0bc@nixpkgs.nixlore.dev>
In-Reply-To: <565851@nixpkgs.nixlore.dev>
References: <565851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565851/commits/057db171a0bc516884d0dbc1d1f8ce78de9895e6
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/ld/ldapvi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ld/ldapvi/package.nix b/pkgs/by-name/ld/ldapvi/package.nix
index f2b39707674f..a928c6cce90a 100644
--- a/pkgs/by-name/ld/ldapvi/package.nix
+++ b/pkgs/by-name/ld/ldapvi/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation {
   pname = "ldapvi";
-  version = "unstable-2012-04-28";
+  version = "1.7-unstable-2010-12-14";
 
   # use latest git, it includes some important patches since 2007 release
   src = fetchgit {
