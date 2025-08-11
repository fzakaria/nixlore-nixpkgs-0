From: "Ignat Loskutov" <ignat.loskutov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libxmlxx-v3: remove me from maintainers
Date: Mon, 11 Aug 2025 23:48:05 +0000
Message-ID: <432953.patch.978f83030590@nixpkgs.nixlore.dev>
In-Reply-To: <432953@nixpkgs.nixlore.dev>
References: <432953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432953/commits/978f8303059051c05a4c2df6113fc29768089caa
X-GitHub-Login: loskutov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxmlxx/v3.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/libxmlxx/v3.nix b/pkgs/development/libraries/libxmlxx/v3.nix
index 5dabe98bd711..c078bfefdadd 100644
--- a/pkgs/development/libraries/libxmlxx/v3.nix
+++ b/pkgs/development/libraries/libxmlxx/v3.nix
@@ -102,7 +102,6 @@ stdenv.mkDerivation rec {
     license = licenses.lgpl2Plus;
     platforms = platforms.unix;
     maintainers = with maintainers; [
-      loskutov
       willow
     ];
   };
