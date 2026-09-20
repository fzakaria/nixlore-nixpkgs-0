From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] libuvc: fix homepage
Date: Sun, 20 Sep 2026 03:08:45 +0000
Message-ID: <565116.patch.b97c4d771f92@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/b97c4d771f9229dc1b135737ddd4c85a7d264567
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libuvc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libuvc/package.nix b/pkgs/by-name/li/libuvc/package.nix
index a47fee9f0b48..1a994d8c17d0 100644
--- a/pkgs/by-name/li/libuvc/package.nix
+++ b/pkgs/by-name/li/libuvc/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
   buildInputs = [ libusb1 ];
 
   meta = {
-    homepage = "https://ken.tossell.net/libuvc/";
+    homepage = "https://github.com/libuvc/libuvc";
     description = "Cross-platform library for USB video devices";
     platforms = lib.platforms.linux;
     license = lib.licenses.lgpl21Plus;
