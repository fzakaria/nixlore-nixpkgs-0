From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] libuvc: fix homepage
Date: Sat, 26 Sep 2026 10:25:14 +0000
Message-ID: <567137.patch.50277fbe2572@nixpkgs.nixlore.dev>
In-Reply-To: <567137@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137/commits/50277fbe257250132a041af1b33fec12f5db61f6
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libuvc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libuvc/package.nix b/pkgs/by-name/li/libuvc/package.nix
index a47fee9f0b48..3b2fd76a5647 100644
--- a/pkgs/by-name/li/libuvc/package.nix
+++ b/pkgs/by-name/li/libuvc/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
   buildInputs = [ libusb1 ];
 
   meta = {
-    homepage = "https://ken.tossell.net/libuvc/";
+    homepage = "https://libuvc.github.io/libuvc/";
     description = "Cross-platform library for USB video devices";
     platforms = lib.platforms.linux;
     license = lib.licenses.lgpl21Plus;
