From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloc: 2.10 -> 2.12
Date: Fri, 13 Nov 2026 06:50:31 +0000
Message-ID: <587536.patch.3d33ba60cd97@nixpkgs.nixlore.dev>
In-Reply-To: <587536@nixpkgs.nixlore.dev>
References: <587536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587536/commits/3d33ba60cd97de281a3c8acc1717cf11cbd93e12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloc/package.nix b/pkgs/by-name/cl/cloc/package.nix
index 7d93bd4d6270..40801c3774bb 100644
--- a/pkgs/by-name/cl/cloc/package.nix
+++ b/pkgs/by-name/cl/cloc/package.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "2.10";
+  version = "2.12";
 in
 stdenv.mkDerivation {
   pname = "cloc";
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
     owner = "AlDanial";
     repo = "cloc";
     rev = "v${version}";
-    sha256 = "sha256-B5dk22H5FeWZ+12A7iwAsJ0ORVfI1stDfue9ZgXBOg4=";
+    sha256 = "sha256-3qOED9kfqXcEn6G6C1rUp5pACzLoLfwEr9QR6RB9wg0=";
   };
 
   setSourceRoot = ''
