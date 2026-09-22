From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbang: 0.141.0 -> 0.143.0
Date: Tue, 22 Sep 2026 20:31:10 +0000
Message-ID: <565996.patch.0480ce7e9316@nixpkgs.nixlore.dev>
In-Reply-To: <565996@nixpkgs.nixlore.dev>
References: <565996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565996/commits/0480ce7e9316e189499327c7fafaa9006450908d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jb/jbang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jb/jbang/package.nix b/pkgs/by-name/jb/jbang/package.nix
index f5a18c5cc5d9..62aa01e46c94 100644
--- a/pkgs/by-name/jb/jbang/package.nix
+++ b/pkgs/by-name/jb/jbang/package.nix
@@ -10,7 +10,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "0.141.0";
+  version = "0.143.0";
   pname = "jbang";
 
   __structuredAttrs = true;
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   src = fetchzip {
     url = "https://github.com/jbangdev/jbang/releases/download/v${version}/${pname}-${version}.tar";
-    sha256 = "sha256-fw87WrmqdVH+NJ+rAnuMukz7qMTRg6CMgLVg/+JPahI=";
+    sha256 = "sha256-r+PFeQnQqNqpGQtqMr1oC3OaydgV4cu8Z5fGJdAmra4=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
