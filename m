From: "chordtoll" <git@chordtoll.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ppl: switch to new mirror
Date: Tue, 06 Jan 2026 04:04:07 +0000
Message-ID: <477350.patch.971a6b027beb@nixpkgs.nixlore.dev>
In-Reply-To: <477350@nixpkgs.nixlore.dev>
References: <477350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477350/commits/971a6b027bebf7b2f8c1e2bd1c76119e1751a303
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/ppl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pp/ppl/package.nix b/pkgs/by-name/pp/ppl/package.nix
index d02dd8dd787a..344eebad0d88 100644
--- a/pkgs/by-name/pp/ppl/package.nix
+++ b/pkgs/by-name/pp/ppl/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
   inherit version;
 
   src = fetchurl {
-    url = "http://bugseng.com/products/ppl/download/ftp/releases/${version}/ppl-${version}.tar.bz2";
+    url = "https://mirror.metanet.ch/sage/spkg/upstream/ppl/ppl-${version}.tar.bz2";
     sha256 = "1wgxcbgmijgk11df43aiqfzv31r3bkxmgb4yl68g21194q60nird";
   };
 
