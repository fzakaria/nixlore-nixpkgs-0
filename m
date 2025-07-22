From: "Thibaut Smith" <thibaut.smith@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lzbench: add maintainer videl
Date: Tue, 22 Jul 2025 22:21:48 +0000
Message-ID: <427583.patch.466aa3be72f6@nixpkgs.nixlore.dev>
In-Reply-To: <427583@nixpkgs.nixlore.dev>
References: <427583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427583/commits/466aa3be72f68aaf57cb6c753402c8d741009ef8
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lz/lzbench/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lz/lzbench/package.nix b/pkgs/by-name/lz/lzbench/package.nix
index a2256ac206fe..f688258a4403 100644
--- a/pkgs/by-name/lz/lzbench/package.nix
+++ b/pkgs/by-name/lz/lzbench/package.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
     description = "In-memory benchmark of open-source LZ77/LZSS/LZMA compressors";
     license = licenses.free;
     platforms = platforms.all;
+    maintainers = with lib.maintainers; [ videl ];
     mainProgram = "lzbench";
   };
 }
