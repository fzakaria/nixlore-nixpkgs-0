From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] arc_unpacker: fix version date
Date: Fri, 07 Aug 2026 01:27:24 +0000
Message-ID: <550063.patch.d694a3b39193@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/d694a3b39193e37b5b942dc9201f7c8a80b07e76
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vn-tools/arc_unpacker/commit/456834ecf2e5686813802c37efd829310485c57d was made at 2021-09-06
---
 pkgs/by-name/ar/arc_unpacker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arc_unpacker/package.nix b/pkgs/by-name/ar/arc_unpacker/package.nix
index 302c9a9fd32f..c7c80a0da7f9 100644
--- a/pkgs/by-name/ar/arc_unpacker/package.nix
+++ b/pkgs/by-name/ar/arc_unpacker/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation {
   pname = "arc_unpacker";
-  version = "unstable-2021-08-06";
+  version = "unstable-2021-09-06";
 
   src = fetchFromGitHub {
     owner = "vn-tools";
