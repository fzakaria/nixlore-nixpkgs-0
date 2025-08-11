From: "Ignat Loskutov" <ignat.loskutov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] format
Date: Mon, 11 Aug 2025 23:48:06 +0000
Message-ID: <432953.patch.a07030c9825a@nixpkgs.nixlore.dev>
In-Reply-To: <432953@nixpkgs.nixlore.dev>
References: <432953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432953/commits/a07030c9825a2f5b07c989f3da15e501a9759674
X-GitHub-Login: loskutov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxmlxx/v3.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libxmlxx/v3.nix b/pkgs/development/libraries/libxmlxx/v3.nix
index c078bfefdadd..7afb37c674cc 100644
--- a/pkgs/development/libraries/libxmlxx/v3.nix
+++ b/pkgs/development/libraries/libxmlxx/v3.nix
@@ -101,8 +101,6 @@ stdenv.mkDerivation rec {
     description = "C++ wrapper for the libxml2 XML parser library, version 3";
     license = licenses.lgpl2Plus;
     platforms = platforms.unix;
-    maintainers = with maintainers; [
-      willow
-    ];
+    maintainers = with maintainers; [ willow ];
   };
 }
