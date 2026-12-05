From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librevenge: 0.0.6 -> 0.0.7
Date: Sat, 05 Dec 2026 15:42:05 +0000
Message-ID: <597979.patch.63a358578c58@nixpkgs.nixlore.dev>
In-Reply-To: <597979@nixpkgs.nixlore.dev>
References: <597979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597979/commits/63a358578c58d798e2e20afe365a9546d5b41fec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librevenge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librevenge/package.nix b/pkgs/by-name/li/librevenge/package.nix
index f95a20070669..f29eb9c476ce 100644
--- a/pkgs/by-name/li/librevenge/package.nix
+++ b/pkgs/by-name/li/librevenge/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "librevenge";
-  version = "0.0.6";
+  version = "0.0.7";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/libwpd/librevenge/librevenge-${finalAttrs.version}/librevenge-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-GerPXOVdf+apkKRRQlic332gx7aHAXl/EzSCy0Txifo=";
+    sha256 = "sha256-j/r2Dim6U6K+y2YlAphwRNcYzVp57g3uFzqIObDzE2A=";
   };
 
   nativeBuildInputs = [ pkg-config ];
