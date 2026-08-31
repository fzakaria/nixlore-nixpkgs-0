From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shellnoob: fix invalid unstable version scheme
Date: Mon, 31 Aug 2026 23:50:59 +0000
Message-ID: <558623.patch.5fffcb62ae26@nixpkgs.nixlore.dev>
In-Reply-To: <558623@nixpkgs.nixlore.dev>
References: <558623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558623/commits/5fffcb62ae262368099b19062758da35bc53373b
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/sh/shellnoob/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shellnoob/package.nix b/pkgs/by-name/sh/shellnoob/package.nix
index 0987c6844485..c63ce9e95ec6 100644
--- a/pkgs/by-name/sh/shellnoob/package.nix
+++ b/pkgs/by-name/sh/shellnoob/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "shellnoob";
-  version = "unstable-2022-03-16";
+  version = "2.1-unstable-2022-03-16";
 
   src = fetchFromGitHub {
     owner = "reyammer";
