From: "binarydigitz01" <binarydigitz01@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-goblins: 0.16.1 -> 0.17.0
Date: Thu, 16 Oct 2025 19:53:25 +0000
Message-ID: <452701.patch.5ec7faa03f69@nixpkgs.nixlore.dev>
In-Reply-To: <452701@nixpkgs.nixlore.dev>
References: <452701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452701/commits/5ec7faa03f694699dd2d3379b773089a288c5e54
X-GitHub-Login: binarydigitz01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://spritely.institute/news/spritely-goblins-v0-17-0-persistence-is-better-than-ever.html
---
 pkgs/by-name/gu/guile-goblins/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-goblins/package.nix b/pkgs/by-name/gu/guile-goblins/package.nix
index ba038e3bbbe9..ffabf52f371f 100644
--- a/pkgs/by-name/gu/guile-goblins/package.nix
+++ b/pkgs/by-name/gu/guile-goblins/package.nix
@@ -12,11 +12,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "guile-goblins";
-  version = "0.16.1";
+  version = "0.17.0";
 
   src = fetchurl {
     url = "https://spritely.institute/files/releases/guile-goblins/guile-goblins-${version}.tar.gz";
-    hash = "sha256-MLuCcarwqgRtxsMONBsvfvrLz30KF6ztLWAyi1JuzoE=";
+    hash = "sha256-IFZEB/HbBx1EDAO8+0xB/UB3iyogyzKbE+pbfbWrU5o=";
   };
 
   strictDeps = true;
