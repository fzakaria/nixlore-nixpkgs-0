From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/53] neko: replace link with actual license
Date: Wed, 03 Sep 2025 21:24:18 +0000
Message-ID: <439982.patch.beddbd32a08f@nixpkgs.nixlore.dev>
In-Reply-To: <439982@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982/commits/beddbd32a08fea72b55504d60ccf124939744e5d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neko/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neko/package.nix b/pkgs/by-name/ne/neko/package.nix
index 1de5f938e47b..b3e654b72396 100644
--- a/pkgs/by-name/ne/neko/package.nix
+++ b/pkgs/by-name/ne/neko/package.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
       lib.licenses.zlib # zlib.ndll
       lib.licenses.asl20 # mod_neko, mod_tora, mbedTLS
       lib.licenses.mit # overall, other libs
-      "https://github.com/HaxeFoundation/neko/blob/v2-3-0/LICENSE#L24-L40" # boehm gc
+      lib.licenses.boehmGC # boehm gc
     ];
     maintainers = with lib.maintainers; [
       marcweber
